From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0pre1175_ef6a75f -> 1.0.0-beta3
Date: Wed, 26 May 2021 14:56:59 +0000
Message-ID: <122665.rc639809705@nixpkgs.nixlore.dev>
In-Reply-To: <122665.rc634851751@nixpkgs.nixlore.dev>
References: <122665@nixpkgs.nixlore.dev> <122665.rc634851751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122665#discussion_r639809705
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,61 +1,70 @@
> [...]
>    enableParallelBuilding = true;
>    hardeningDisable = [ "fortify" ];
>    outputs = [ "bin" "dev" "out" "static" ];
>  
> -  patches = [ ./nix-cflags.patch ];
> +  patches = [
> +    # Should be removed as https://github.com/terralang/terra/pull/495 get merged and released.
> +    ./get-compiler-from-envvar-fix-cpu-detection.patch

Oh, I've got it. I was too fixated with starting off release-1.0.0-beta3 and then adding patches on top of it.
