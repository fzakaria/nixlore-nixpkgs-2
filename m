From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: support darwin platform
Date: Sat, 14 Nov 2020 23:29:01 +0000
Message-ID: <103748.rc523475915@nixpkgs.nixlore.dev>
In-Reply-To: <103748.patch.a9b077b5dd2d@nixpkgs.nixlore.dev>
References: <103748@nixpkgs.nixlore.dev> <103748.patch.a9b077b5dd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103748#discussion_r523475915
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/4/chicken.nix b/pkgs/development/compilers/chicken/4/chicken.nix
> @@ -21,24 +21,32 @@ stdenv.mkDerivation {
> [...]
>  
> -  setupHook = lib.ifEnable (bootstrap-chicken != null) ./setup-hook.sh;
> +  setupHook = lib.optional (bootstrap-chicken != null) ./setup-hook.sh;
>  
> -  buildFlags = [ "PLATFORM=${platform}" "PREFIX=$(out)" "VARDIR=$(out)/var/lib" ];
> -  installFlags = [ "PLATFORM=${platform}" "PREFIX=$(out)" "VARDIR=$(out)/var/lib" ];
> +  # -fno-strict-overflow is not a supported argument in clang on darwin
> +  hardeningDisable = (lib.optionals stdenv.isDarwin ["strictoverflow"]);

```suggestion
  hardeningDisable = lib.optionals stdenv.isDarwin [ "strictoverflow" ];
```
I know, it's just a style preference, but you do add some unneeded parenthesis.
