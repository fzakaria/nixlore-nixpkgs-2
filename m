From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Tue, 11 Jul 2023 12:12:59 +0000
Message-ID: <242534.rc1259645714@nixpkgs.nixlore.dev>
In-Reply-To: <242534.rc1258407885@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.rc1258407885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1259645714
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  version = "4.3.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/BloodHoundAD/BloodHound/releases/download/v${version}/BloodHound-linux-x64.zip";
> +    sha256 = "sha256-OtQNrbPGAw5WoDeli6+REcx9ajor0CeF89L7Gg44aB0=";
> +  };
> +
> +  rpath = lib.makeLibraryPath [

I'm getting an issue while using patchelf, I've removed the `--suffix LD_LIBRARY_PATH ${rpath}` and added to the `patchelf` line `--set-rpath ${finalAttrs.rpath}`, then I saw a missing library `libffmpeg.so`, so I added ` vivaldi-ffmpeg-codecs` that contains `libffmpeg.so` to the `rpath` variable.
```nix
  buildInputs = [
    gtk3 # needed for GSETTINGS_SCHEMAS_PATH
  ];

  nativeBuildInputs = [ makeWrapper ];

  dontBuild = true;
  dontPatchELF = false;

  installPhase = ''
    runHook preInstall
    ls -lah
    mkdir -p $out/{bin,lib,/lib/BloodHound}
    mv * $out/lib/BloodHound
    chmod +x $out/lib/BloodHound/BloodHound

    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
       $out/lib/BloodHound/BloodHound --set-rpath ${finalAttrs.rpath}


    makeWrapper $out/lib/BloodHound/BloodHound $out/bin/BloodHound \
      --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH \
      --suffix PATH : ${lib.makeBinPath [xdg-utils]} \

    runHook postInstall
  '';
```
Running the binary now gives me this in dmesg : 
```
> [1]    3325649 trace trap (core dumped)  ./BloodHound
# in dmesg
[138298.025413] traps: ThreadPoolForeg[3328187] trap int3 ip:560215d73543 sp:7f5065e91060 error:0 in BloodHound[5602154dc000+6068000]
```
Trying to debug using gdb isn't helpful much as there is no debugging symbols, should I try to compile the binary with debugging symbols and investigate?
