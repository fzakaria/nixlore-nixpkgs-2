From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_beta: init at version 16beta3
Date: Mon, 14 Aug 2023 05:23:07 +0000
Message-ID: <249030.rc1292983803@nixpkgs.nixlore.dev>
In-Reply-To: <249030.patch.76c3b63f43fb@nixpkgs.nixlore.dev>
References: <249030@nixpkgs.nixlore.dev> <249030.patch.76c3b63f43fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249030#discussion_r1292983803
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -98,7 +98,7 @@ let
>        ++ lib.optionals jitSupport [ "--with-llvm" ];
>  
>      patches = [
> -      ./patches/disable-resolve_symlinks.patch
> +      (if atLeast "16" then ./patches/disable-normalize_exec_path.patch else ./patches/disable-resolve_symlinks.patch)

Note that this line is not moved/the order for patches isn't changed, to avoid spurious rebuilds on other versions. If it's less readable I'm fine with changing it, though.
