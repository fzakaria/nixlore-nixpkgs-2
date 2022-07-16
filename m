From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: return autoupdater
Date: Sat, 16 Jul 2022 09:17:47 +0000
Message-ID: <169493.rc922656509@nixpkgs.nixlore.dev>
In-Reply-To: <169493.rc922518279@nixpkgs.nixlore.dev>
References: <169493@nixpkgs.nixlore.dev> <169493.rc922518279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169493#discussion_r922656509
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -95,6 +95,11 @@ python3Packages.buildPythonApplication rec {
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    inherit pname version;
> +    url = "https://github.com/bottlesdevs/Bottles.git";

`nix eval -f . --json bottles.src.drvAttrs | jq .`
``` json
{
  "SSL_CERT_FILE": "/no-cert-file.crt",
  "__ignoreNulls": true,
  "args": [
    "-e",
    "/nix/store/lphxcbw5wqsjskipaw1fb8lcf6pm6ri6-builder.sh"
  ],
  "buildInputs": [],
  "builder": "/nix/store/3j18grljsyy4nxc078g00sy4cx6cf16g-bash-5.1-p16/bin/bash",
  "configureFlags": [],
  "curlOpts": "",
  "curlOptsList": "",
  "depsBuildBuild": [],
  "depsBuildBuildPropagated": [],
  "depsBuildTarget": [],
  "depsBuildTargetPropagated": [],
  "depsHostHost": [],
  "depsHostHostPropagated": [],
  "depsTargetTarget": [],
  "depsTargetTargetPropagated": [],
  "doCheck": false,
  "doInstallCheck": false,
  "downloadToTemp": true,
  "executable": false,
  "impureEnvVars": [
    "http_proxy",
    "https_proxy",
    "ftp_proxy",
    "all_proxy",
    "no_proxy",
    "NIX_CURL_FLAGS",
    "NIX_HASHED_MIRRORS",
    "NIX_CONNECT_TIMEOUT",
    "NIX_MIRRORS_alsa",
    "NIX_MIRRORS_apache",
    "NIX_MIRRORS_bioc",
    "NIX_MIRRORS_bitlbee",
    "NIX_MIRRORS_centos",
    "NIX_MIRRORS_cpan",
    "NIX_MIRRORS_debian",
    "NIX_MIRRORS_fedora",
    "NIX_MIRRORS_gcc",
    "NIX_MIRRORS_gentoo",
    "NIX_MIRRORS_gnome",
    "NIX_MIRRORS_gnu",
    "NIX_MIRRORS_gnupg",
    "NIX_MIRRORS_hackage",
    "NIX_MIRRORS_hashedMirrors",
    "NIX_MIRRORS_ibiblioPubLinux",
    "NIX_MIRRORS_imagemagick",
    "NIX_MIRRORS_kde",
    "NIX_MIRRORS_kernel",
    "NIX_MIRRORS_luarocks",
    "NIX_MIRRORS_maven",
    "NIX_MIRRORS_mozilla",
    "NIX_MIRRORS_mysql",
    "NIX_MIRRORS_openbsd",
    "NIX_MIRRORS_opensuse",
    "NIX_MIRRORS_osdn",
    "NIX_MIRRORS_postgresql",
    "NIX_MIRRORS_pypi",
    "NIX_MIRRORS_qt",
    "NIX_MIRRORS_roy",
    "NIX_MIRRORS_sageupstream",
    "NIX_MIRRORS_samba",
    "NIX_MIRRORS_savannah",
    "NIX_MIRRORS_sourceforge",
    "NIX_MIRRORS_steamrt",
    "NIX_MIRRORS_tcsh",
    "NIX_MIRRORS_testpypi",
    "NIX_MIRRORS_ubuntu",
    "NIX_MIRRORS_xfce",
    "NIX_MIRRORS_xorg"
  ],
  "mirrorsFile": "/nix/store/7s4lad3h36fry9iblbxmqdwiv7zlky4l-mirrors-list",
  "name": "source",
  "nativeBuildInputs": [
    "/nix/store/4f6fm122zp0nwjc74pnvy6s2y8z4nkwm-curl-7.83.1-dev",
    "/nix/store/bwbwx0kc1c1hz5l97dr124fd62aswc22-unzip-6.0",
    "/nix/store/53nfnxv2qf02jl48bgxabk8wlc3ivmhx-glibc-locales-2.34-210"
  ],
  "nixpkgsVersion": "22.11",
  "outputHash": "sha256-KIDLRqDLFTsVAczRpTchnUtKJfVHqbYzf8MhIR5UdYY=",
  "outputHashAlgo": "sha256",
  "outputHashMode": "recursive",
  "outputs": [
    "out"
  ],
  "patches": [],
  "postFetch": "unpackDir=\"$TMPDIR/unpack\"\nmkdir \"$unpackDir\"\ncd \"$unpackDir\"\n\nrenamed=\"$TMPDIR/2022.5.28-trento-3.tar.gz\"\nmv \"$downloadedFile\" \"$renamed\"\nunpackFile \"$renamed\"\nchmod -R +w \"$unpackDir\"\nif [ $(ls \"$unpackDir\" | wc -l) != 1 ]; then\n  echo \"error: zip file must contain a single file or directory.\"\n  echo \"hint: Pass stripRoot=false; to fetchzip to assume flat list of files.\"\n  exit 1\nfi\nfn=$(cd \"$unpackDir\" && echo *)\nif [ -f \"$unpackDir/$fn\" ]; then\n  mkdir $out\nfi\nmv \"$unpackDir/$fn\" \"$out\"\n\n\nchmod 755 \"$out\"\n",
  "postHook": null,
  "preferHashedMirrors": true,
  "preferLocalBuild": true,
  "propagatedBuildInputs": [],
  "propagatedNativeBuildInputs": [],
  "showURLs": false,
  "stdenv": "/nix/store/1hb1k600qhl39z7xp3nlflwir3jqnsz4-stdenv-linux",
  "strictDeps": false,
  "system": "x86_64-linux",
  "urls": [
    "https://github.com/bottlesdevs/bottles/archive/2022.5.28-trento-3.tar.gz"
  ],
  "userHook": null
}

```
