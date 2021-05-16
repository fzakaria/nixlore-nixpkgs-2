From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0pre1175_ef6a75f -> 1.0.0-beta3
Date: Sun, 16 May 2021 06:12:59 +0000
Message-ID: <122665.rc633048423@nixpkgs.nixlore.dev>
In-Reply-To: <122665.patch.158f59917fea@nixpkgs.nixlore.dev>
References: <122665@nixpkgs.nixlore.dev> <122665.patch.158f59917fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122665#discussion_r633048423
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,61 +1,70 @@
> [...]
> +    sha256 = "15ik32xnwyf3g57jvvaz24f6a18lv3a86341rzjbs30kd5045qzd";
>    };
>  
> -  nativeBuildInputs = [ lua ];
> -  buildInputs = with llvmPackages; [ llvm clang-unwrapped ncurses ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    (symlinkJoin {

I ended copying seylerius solution, it's cleaner.
