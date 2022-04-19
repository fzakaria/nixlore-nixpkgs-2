From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 14:06:58 +0000
Message-ID: <169232.rc853120905@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852960854@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852960854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r853120905
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/uasm/default.nix b/pkgs/development/compilers/uasm/default.nix
> @@ -14,9 +20,23 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-CIbHPKJa60SyJeFgF1Tux7RfJZBChhUVXR7HGa+gCtQ=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

> Sure but most likely it will only be discovered X days/months later which puts unnecessary extra maintenance work onto us.

I still think this wouldn't actually happen since we still have `{aarch64,x86_64}-darwin` running in CI. The only way I can see this happening is someone bumping this and ignoring the CI checks (that I know it happens sometimes, but we shouldn't).
