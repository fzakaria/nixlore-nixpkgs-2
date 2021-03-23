From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter 1.22.4 -> 2.0.3, dart 2.10.5 -> 2.12.2
Date: Tue, 23 Mar 2021 01:20:03 +0000
Message-ID: <117116.c804512378@nixpkgs.nixlore.dev>
In-Reply-To: <117116@nixpkgs.nixlore.dev>
References: <117116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117116#issuecomment-804512378
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I also tried to update this derivation and found a couple of things that would be good to merge in here too:
> 
> ```diff
> diff --git a/mkFlutter.nix b/mkFlutter.nix
> index 4a7aa0d..61d1327 100644
> --- a/mkFlutter.nix
> +++ b/mkFlutter.nix
> @@ -30,6 +30,7 @@
>  , libXi
>  , libXext
>  , libGL
> +, chromium
>  , nspr
>  , nss
>  , systemd
> @@ -45,7 +46,6 @@ let
>  
>      postPatch = ''
>        patchShebangs --build ./bin/
> -      find ./bin/ -executable -type f -exec patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) {} \;
>      '';
>  
>      buildPhase = ''
> @@ -104,6 +104,9 @@ let
>          which
>          xz
>  
> +        # needs chrome for web development
> +        chromium
> +
>          # flutter test requires this lib
>          libGLU
>  
> @@ -137,6 +140,7 @@ runCommand drvName
>      #!${bash}/bin/bash
>      export PUB_CACHE=''${PUB_CACHE:-"$HOME/.pub-cache"}
>      export ANDROID_EMULATOR_USE_SYSTEM_LIBS=1
> +    export CHROME_EXECUTABLE=${chromium}/bin/chromium
>      ${fhsEnv}/bin/${drvName}-fhs-env ${flutter}/bin/flutter --no-version-check "$@"
>    '';
>    preferLocalBuild = true;
> @@ -155,7 +159,6 @@ runCommand drvName
>    };
>  } ''
>    mkdir -p $out/bin
> -
>    echo -n "$startScript" > $out/bin/${pname}
>    chmod +x $out/bin/${pname}
>  ''
> ```
> 
> More in details:
> 
> ```diff
> -      find ./bin/ -executable -type f -exec patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) {} \;
> ```
> 
> All executables files in `./bin` are actually shell scripts and `patchelf` will complain about it during compilation.
> 
> ```diff
> +    export CHROME_EXECUTABLE=${chromium}/bin/chromium
> ```
> 
> Flutter 2 will now have web development as a compilation target, hence `flutter doctor` will complain about it if no browser is present. `chromium` here looks like a good choice to avoid enable `allowUnfree`.
> 
> I also noticed that in `mkDerivation`, we do not specify the `version`, which should make the upgrade system not work as expected. I will therefore suggest to also add an:
> 
> ```
> inherit patches version;
> ```
> 
> Hope it was useful! ;)

I think that adding `chromium` to the derivation is overkill. If you want to use Chrome you can export `CHROME_EXECUTABLE` environment variable yourself, and this is also good because maybe you don't have Chromium but have Google Chrome/Brave/Any other Chromium based browser installed, and can use what you want.

But yeah, maybe it would be better to document this somewhere.

About the `patchelf`: it used to be needed. Flutter had some non-static binaries in the past, and without `patchelf` they would fail in confusing ways. Maybe this is not needed anymore, but needs to be checked.

The version change makes sense.

> Anyway, there is an issue with the current approach of separating dart and flutter. That is, the dart compiler cannot find flutter by default (i.e. if you add both flutter and dart to a mkShell).
> 
> This is sometimes needed, for example when running
> 
> ```
> $ dart pub outdated --mode=null-safety
> Package doesn't exist (the Flutter SDK is not available).
> ```
> 
> Running the same command as `flutter pub outdated --mode=null-safety` works.
> 
> Is there an easy way to "enter" the flutter's fhsEnv? That would allow to have a working dart and could also be handy for development, I believe.

I think using `flutter pub` instead is a good workaround no :thinking: ?
