From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CrystFEL: support aarch64-linux and HDF5 on Darwin
Date: Tue, 07 Mar 2023 20:35:56 +0000
Message-ID: <218968.rc1128555872@nixpkgs.nixlore.dev>
In-Reply-To: <218968.patch.f43390024ce7@nixpkgs.nixlore.dev>
References: <218968@nixpkgs.nixlore.dev> <218968.patch.f43390024ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218968#discussion_r1128555872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -38,30 +37,25 @@
> [...]
> -      export NIX_LDFLAGS="-L${gfortran.cc}/lib64 -L${gfortran.cc}/lib $NIX_LDFLAGS";
> -    '';
> -    makeFlags = [ "CFLAGS='-DNIX_PROVIDED_SYMOP_FILE=\"${placeholder "out"}/share/syminfo.lib\"" ];
> +    env.NIX_CFLAGS_COMPILE = "-DNIX_PROVIDED_SYMOP_FILE=\"${placeholder "out"}/share/ccp4/syminfo.lib\"";
>  
>      patches = [
> +      # This circumvents the original autoconf/CMake based build and uses meson instead
> +      ./add-meson-build.patch

Did you write that yourself? If so did you try to upstream it?
