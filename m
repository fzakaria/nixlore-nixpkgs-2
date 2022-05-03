From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwe: rename to greenwithenvy, 0.15.4 -> 0.15.5
Date: Tue, 03 May 2022 13:07:46 +0000
Message-ID: <167562.rc863753712@nixpkgs.nixlore.dev>
In-Reply-To: <167562.patch.eaf4ef3acd24@nixpkgs.nixlore.dev>
References: <167562@nixpkgs.nixlore.dev> <167562.patch.eaf4ef3acd24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167562#discussion_r863753712
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/greenwithenvy/default.nix b/pkgs/tools/misc/greenwithenvy/default.nix
> @@ -68,20 +70,26 @@ in stdenv.mkDerivation rec {
> [...]
>        --add-flags "$out/lib/gwe-bin" \
>        --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib" \
>        --prefix PATH : "${builtins.concatStringsSep ":" [ (lib.makeBinPath [ nvidia_x11 nvidia_x11.settings ]) "/run/wrappers/bin" ]}" \
> -      --unset "SHELL" \
>        ''${gappsWrapperArgs[@]}
>    '';
>  
> +  passthru.tests.version = testVersion { package = greenwithenvy; };

```suggestion
  passthru.tests.version = testers.testVersion { package = greenwithenvy; };
```
