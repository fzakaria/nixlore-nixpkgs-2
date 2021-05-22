From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0pre1175_ef6a75f -> 1.0.0-beta3
Date: Sat, 22 May 2021 01:12:26 +0000
Message-ID: <122665.rc637333422@nixpkgs.nixlore.dev>
In-Reply-To: <122665.rc634851751@nixpkgs.nixlore.dev>
References: <122665@nixpkgs.nixlore.dev> <122665.rc634851751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122665#discussion_r637333422
X-GitHub-Login: sableseyler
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

I don't get it. What's stopping you from just pointing your fetch at https://github.com/terralang/terra/commit/8f3b656ff5345717fffcbd476c431167e1a6fe7c since https://github.com/terralang/terra/pull/496 has already been merged?
