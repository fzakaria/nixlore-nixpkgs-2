From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfram-engine: init at 13.0.1
Date: Sun, 03 Mar 2024 01:24:25 +0000
Message-ID: <166909.c1974968117@nixpkgs.nixlore.dev>
In-Reply-To: <166909@nixpkgs.nixlore.dev>
References: <166909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166909#issuecomment-1974968117
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to necro, but re:
> [...] requires manual download of the installer from the Wolfram web site. That's because it can not be redistributed.

Aren't these 2 separate concerns? For the latter, `license = lib.licenses.unfree;` is stopping Hydra from redistributing it, but for the former, the problem to solve is that downloading the installer shell script [from the CDN](https://files.wolframcdn.com/WolframEngine/13.3.0.0/WolframEngine_13.3.0_LINUX.sh) doesn't work without a token. (It's not a question of licensing, since you don't need to authenticate to get a token; the download page explicitly says the *next* step is provisioning a license.)

I was wondering if it's possible to use the [official Docker image](https://hub.docker.com/r/wolframresearch/wolframengine) as the source for this derivation, at least when `lang == "en"`. After some time, I came up with an expression for fetching the relevant layer from Docker Hub, and with some wrangling the file tree is nearly identical to the one resulting from running the install script (`Unix/Installer/MathInstaller` in the self-extracting archive).

Nix expressions
`default.nix`:
```nix
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/23.11.tar.gz") {
	overlays = [ (import overlays/pullLayer.nix) ];
}
, lib ? pkgs.lib
, runCommand ? pkgs.runCommand
}: {
	current = let
		version = "13.3.0";
	in runCommand "wolfram-engine-${version}-source" {
		src = builtins.path {
			name = "wolfram-engine-${version}-selfextract";
			path = ./WolframEngine_${version}_LINUX.sh;
			recursive = false;
			sha256 = "96106ac8ed6d0e221a68d846117615c14025320f927e5e0ed95b1965eda68e31";
		};
		meta.license = lib.licenses.unfree;
	} ''
		# matching current unpackPhase:

		cd $TMPDIR
		# find offset from file
		offset=$(sh -c "$(grep -axm1 -e 'offset=.*' $src); echo \$offset" $src)
		dd if="$src" ibs=$offset skip=1 | tar -xf -
		cd Unix

		# matching first half of current installPhase:

		cd Installer
		sed -i -e 's/^PATH=/# PATH=/' -e 's/=`id -[ug]`/=0/' MathInstaller

		# Installer wants to write default config in HOME
		export HOME=$(mktemp -d)

		# Fix the installation script
		patchShebangs MathInstaller
		substituteInPlace MathInstaller \
			--replace '`hostname`' "" \
			--replace "chgrp" "# chgrp" \
			--replace "chown" ": # chown"

		# Install the desktop items
		export XDG_DATA_HOME="$out/share"

		./MathInstaller -auto -createdir=y -execdir=$out/bin -targetdir=$out/libexec/WolframEngine -silent
	'';
	proposed = let
		version = "13.3.0";
		layerTarball = pkgs.dockerTools.pullLayer {
			imageName = "wolframresearch/wolframengine";
			layerDigestSHA256 = "5dd73b62ca1e309208e3577fa06fdc7875f8c765d5171d3738869c22ecda5508"; # update with `skopeo inspect 'docker://${imageName}:${imageTag}' | jq -r '.LayersData[-1].Digest'`
			meta.license = lib.licenses.unfree;
		};
	in runCommand "wolfram-engine-${version}-source" {
		inherit (layerTarball) meta;
	} ''
		mkdir -p "$out"; tar -xf '${layerTarball}' -C "$out"
		# I know you should be able to set the perms for moving within $out, but I'm tired and can't figure it out
		mkdir $out/libexec; cp -aT $out/usr/local/Wolfram/WolframEngine/13.3 $out/libexec/WolframEngine
		chmod +rwx $out/usr/local/Wolfram/WolframEngine; chmod -R +rw $out/usr/local/Wolfram/WolframEngine/13.3; rm -fr $out/usr/local/Wolfram/WolframEngine/13.3
		cp -at $out $out/usr/share
		chmod +rwx $out/usr; chmod -R +rw $out/usr/share; rm -fr $out/usr/share
		chmod -R +rw $out/var; rm -fr $out/var
		for f in $(find $out -type f -name .wh..wh..opq -empty); do chmod +rwx $(dirname $f); rm -f $f; done
	'';
}
```
`overlays/pullLayer.nix`:
```nix
final: prev: {
	dockerTools = prev.dockerTools // {
		pullLayer =
			{ imageName
			, layerDigestSHA256
			, name ? let
				shortHash = if layerDigestSHA256 == "" then "unknown" else prev.lib.substring 0 12 layerDigestSHA256;
			in "docker-layer-${prev.lib.replaceStrings [ "/" ":" ] [ "-" "-" ] imageName}-${shortHash}.tar.gz"
			, meta ? {}
			}: prev.runCommand name {
				inherit meta;
				impureEnvVars = prev.lib.fetchers.proxyImpureEnvVars;
				layerDigest = "sha256:" + layerDigestSHA256;
				nativeBuildInputs = [ prev.cacert prev.curl prev.jq ];
				outputHash = layerDigestSHA256;
				outputHashAlgo = "sha256";
			} ''
				# skopeo doesn't and won't allow downloading individual layers: https://github.com/containers/skopeo/issues/2005
				# so we'll use this more direct method (edited into OP, not an answer): https://devops.stackexchange.com/q/2731
				token="$(curl --silent --header GET "https://auth.docker.io/token?service=registry.docker.io&scope=repository:${imageName}:pull" \
					| jq -r '.token')"
				uri="https://registry-1.docker.io/v2/${imageName}/blobs/$layerDigest"
				printf "Fetching %s..." "$uri"
				curl --location --request GET --header "Authorization: Bearer $token" "$uri" >"$out"
			'';
	};
}
```
diff
(output of `NIXPKGS_ALLOW_UNFREE=1 nix-build --pure; diffoscope $(realpath result) $(realpath result-2)`)
```
--- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source
+++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source
├── file list
│ @@ -1,3 +1,7 @@
│ -bin
│ +applications-merged
│ +etc
│  libexec
│ -share
│ +opt
│ +share
│ +tmp
│ +usr
│   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec
├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec
│ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine
│ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine
│ │ ├── file list
│ │ │ @@ -1,9 +1,8 @@
│ │ │  .CreationID
│ │ │  .Revision
│ │ │  .VersionID
│ │ │  AddOns
│ │ │  Configuration
│ │ │  Executables
│ │ │ -InstallerLog
│ │ │  LICENSE.txt
│ │ │  SystemFiles
│ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles
│ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles
│ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components
│ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components
│ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components/CompiledLayerTools
│ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components/CompiledLayerTools
│ │ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components/CompiledLayerTools/LibraryResources
│ │ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components/CompiledLayerTools/LibraryResources
│ │ │ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components/CompiledLayerTools/LibraryResources/Linux-ARM64
│ │ │ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components/CompiledLayerTools/LibraryResources/Linux-ARM64
│ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ +  Size: 24576     	Blocks: 48         IO Block: 4096   directory
│ │ │ │ │ │ │ │ -  Size: 28672     	Blocks: 56         IO Block: 4096   directory
│ │ │ │ │ │ │ │  Device: 8,18	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ -  Size: 28672     	Blocks: 56         IO Block: 4096   directory
│ │ │ │ │ │ │ │ +  Size: 24576     	Blocks: 48         IO Block: 4096   directory
│ │ │ │ │ │ │ │  Device: 8,18	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components/CompiledLayerTools/LibraryResources/Linux-x86-64
│ │ │ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components/CompiledLayerTools/LibraryResources/Linux-x86-64
│ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ +  Size: 24576     	Blocks: 48         IO Block: 4096   directory
│ │ │ │ │ │ │ │ -  Size: 28672     	Blocks: 56         IO Block: 4096   directory
│ │ │ │ │ │ │ │  Device: 8,18	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ -  Size: 28672     	Blocks: 56         IO Block: 4096   directory
│ │ │ │ │ │ │ │ +  Size: 24576     	Blocks: 48         IO Block: 4096   directory
│ │ │ │ │ │ │ │  Device: 8,18	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components/CompiledLayerTools/LibraryResources/MacOSX-ARM64
│ │ │ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components/CompiledLayerTools/LibraryResources/MacOSX-ARM64
│ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ +  Size: 24576     	Blocks: 48         IO Block: 4096   directory
│ │ │ │ │ │ │ │ -  Size: 28672     	Blocks: 56         IO Block: 4096   directory
│ │ │ │ │ │ │ │  Device: 8,18	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ -  Size: 28672     	Blocks: 56         IO Block: 4096   directory
│ │ │ │ │ │ │ │ +  Size: 24576     	Blocks: 48         IO Block: 4096   directory
│ │ │ │ │ │ │ │  Device: 8,18	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components/CompiledLayerTools/LibraryResources/MacOSX-x86-64
│ │ │ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Components/CompiledLayerTools/LibraryResources/MacOSX-x86-64
│ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ +  Size: 24576     	Blocks: 48         IO Block: 4096   directory
│ │ │ │ │ │ │ │ -  Size: 28672     	Blocks: 56         IO Block: 4096   directory
│ │ │ │ │ │ │ │  Device: 8,18	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ -  Size: 28672     	Blocks: 56         IO Block: 4096   directory
│ │ │ │ │ │ │ │ +  Size: 24576     	Blocks: 48         IO Block: 4096   directory
│ │ │ │ │ │ │ │  Device: 8,18	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/FrontEnd
│ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/FrontEnd
│ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/FrontEnd/SystemResources
│ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/FrontEnd/SystemResources
│ │ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/FrontEnd/SystemResources/Bitmaps
│ │ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/FrontEnd/SystemResources/Bitmaps
│ │ │ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/FrontEnd/SystemResources/Bitmaps/Popups
│ │ │ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/FrontEnd/SystemResources/Bitmaps/Popups
│ │ │ │ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/FrontEnd/SystemResources/Bitmaps/Popups/CodeCompletion
│ │ │ │ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/FrontEnd/SystemResources/Bitmaps/Popups/CodeCompletion
│ │ │ │ │ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/FrontEnd/SystemResources/Bitmaps/Popups/CodeCompletion/Thumbnails
│ │ │ │ │ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/FrontEnd/SystemResources/Bitmaps/Popups/CodeCompletion/Thumbnails
│ │ │ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │ │ +  Size: 401408    	Blocks: 792        IO Block: 4096   directory
│ │ │ │ │ │ │ │ │ │ -  Size: 397312    	Blocks: 784        IO Block: 4096   directory
│ │ │ │ │ │ │ │ │ │  Device: 8,18	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │ │ -  Size: 397312    	Blocks: 784        IO Block: 4096   directory
│ │ │ │ │ │ │ │ │ │ +  Size: 401408    	Blocks: 792        IO Block: 4096   directory
│ │ │ │ │ │ │ │ │ │  Device: 8,18	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Installation
│ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Installation
│ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Installation/wolfram-mathematica13.desktop
│ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Installation/wolfram-mathematica13.desktop
│ │ │ │ │ @@ -1,10 +1,10 @@
│ │ │ │ │  [Desktop Entry]
│ │ │ │ │  Version=1.0
│ │ │ │ │  Type=Application
│ │ │ │ │  Name=Engine 13
│ │ │ │ │  Comment=Technical Computing System
│ │ │ │ │ -TryExec=/nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/Executables/Mathematica
│ │ │ │ │ -Exec=/nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/Executables/Mathematica --name M-13.3 %F
│ │ │ │ │ +TryExec=/usr/local/Wolfram/WolframEngine/13.3/Executables/Mathematica
│ │ │ │ │ +Exec=/usr/local/Wolfram/WolframEngine/13.3/Executables/Mathematica --name M-13.3 %F
│ │ │ │ │  Icon=wolfram-mathematica
│ │ │ │ │  StartupWMClass=M-13.3
│ │ │ │ │  MimeType=application/mathematica;application/x-mathematica;application/vnd.wolfram.nb;application/vnd.wolfram.cdf;application/vnd.wolfram.player;application/vnd.wolfram.mathematica.package;application/vnd.wolfram.wl;x-scheme-handler/wolfram+cloudobject;x-scheme-handler/wolframmathematica+cloudobject;
│ │ │ │ │ ├── stat {}
│ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │  
│ │ │ │ │ │ -  Size: 712       	Blocks: 8          IO Block: 4096   regular file
│ │ │ │ │ │ +  Size: 598       	Blocks: 8          IO Block: 4096   regular file
│ │ │ │ │ │  Device: 8,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │  
│ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Links
│ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Links
│ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Links/NETLink
│ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Links/NETLink
│ │ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Links/NETLink/Documentation
│ │ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Links/NETLink/Documentation
│ │ │ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Links/NETLink/Documentation/apidocs
│ │ │ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/libexec/WolframEngine/SystemFiles/Links/NETLink/Documentation/apidocs
│ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ +  Size: 28672     	Blocks: 56         IO Block: 4096   directory
│ │ │ │ │ │ │ │ -  Size: 32768     	Blocks: 64         IO Block: 4096   directory
│ │ │ │ │ │ │ │  Device: 8,18	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ -  Size: 32768     	Blocks: 64         IO Block: 4096   directory
│ │ │ │ │ │ │ │ +  Size: 28672     	Blocks: 56         IO Block: 4096   directory
│ │ │ │ │ │ │ │  Device: 8,18	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/share
├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/share
│ ├── file list
│ │ @@ -1,4 +1,5 @@
│ │ +Mathematica
│ │ +doc
│ │ -applications
│ │ -desktop-directories
│ │  icons
│ │ +man
│ │  mime
│ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/share/icons
│ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/share/icons
│ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/share/icons/hicolor
│ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/share/icons/hicolor
│ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/share/icons/hicolor/128x128
│ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/share/icons/hicolor/128x128
│ │ │ │ ├── file list
│ │ │ │ │ @@ -1,2 +1 @@
│ │ │ │ │ -apps
│ │ │ │ │  mimetypes
│ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/share/icons/hicolor/128x128/mimetypes
│ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/share/icons/hicolor/128x128/mimetypes
│ │ │ │ │ ├── file list
│ │ │ │ │ │ @@ -1,10 +1 @@
│ │ │ │ │ │ +application-vnd.wolfram.wls.png
│ │ │ │ │ │ -application-vnd.wolfram.cdf.png
│ │ │ │ │ │ -application-vnd.wolfram.mathematica.package.png
│ │ │ │ │ │ -application-vnd.wolfram.nb.png
│ │ │ │ │ │ -application-vnd.wolfram.player.png
│ │ │ │ │ │ -application-vnd.wolfram.wl.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.cdf.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.mathematica.package.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.nb.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.player.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.wl.png
│ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/share/icons/hicolor/32x32
│ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/share/icons/hicolor/32x32
│ │ │ │ ├── file list
│ │ │ │ │ @@ -1,2 +1 @@
│ │ │ │ │ -apps
│ │ │ │ │  mimetypes
│ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/share/icons/hicolor/32x32/mimetypes
│ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/share/icons/hicolor/32x32/mimetypes
│ │ │ │ │ ├── file list
│ │ │ │ │ │ @@ -1,10 +1 @@
│ │ │ │ │ │ +application-vnd.wolfram.wls.png
│ │ │ │ │ │ -application-vnd.wolfram.cdf.png
│ │ │ │ │ │ -application-vnd.wolfram.mathematica.package.png
│ │ │ │ │ │ -application-vnd.wolfram.nb.png
│ │ │ │ │ │ -application-vnd.wolfram.player.png
│ │ │ │ │ │ -application-vnd.wolfram.wl.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.cdf.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.mathematica.package.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.nb.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.player.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.wl.png
│ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/share/icons/hicolor/64x64
│ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/share/icons/hicolor/64x64
│ │ │ │ ├── file list
│ │ │ │ │ @@ -1,2 +1 @@
│ │ │ │ │ -apps
│ │ │ │ │  mimetypes
│ │ │ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/share/icons/hicolor/64x64/mimetypes
│ │ │ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/share/icons/hicolor/64x64/mimetypes
│ │ │ │ │ ├── file list
│ │ │ │ │ │ @@ -1,10 +1 @@
│ │ │ │ │ │ +application-vnd.wolfram.wls.png
│ │ │ │ │ │ -application-vnd.wolfram.cdf.png
│ │ │ │ │ │ -application-vnd.wolfram.mathematica.package.png
│ │ │ │ │ │ -application-vnd.wolfram.nb.png
│ │ │ │ │ │ -application-vnd.wolfram.player.png
│ │ │ │ │ │ -application-vnd.wolfram.wl.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.cdf.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.mathematica.package.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.nb.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.player.png
│ │ │ │ │ │ -gnome-mime-application-vnd.wolfram.wl.png
│ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/share/mime
│ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/share/mime
│ │ │   --- /nix/store/zir5mf7hckmprgy3r7zyd6p7g7scnjpa-wolfram-engine-13.3.0-source/share/mime/packages
│ │ ├── +++ /nix/store/z9lk6ljnk9zn74rgxx31k2kbd26d7jr4-wolfram-engine-13.3.0-source/share/mime/packages
│ │ │ ├── file list
│ │ │ │ @@ -1,4 +1 @@
│ │ │ │ +application-vnd.wolfram.wls.xml
│ │ │ │ -application-vnd.wolfram.cdf.xml
│ │ │ │ -application-vnd.wolfram.mathematica.package.xml
│ │ │ │ -application-vnd.wolfram.nb.xml
│ │ │ │ -application-vnd.wolfram.wl.xml
```
