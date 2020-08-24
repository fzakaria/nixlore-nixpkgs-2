From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: fix dynamic library loading, wrap for cross-compilation
Date: Mon, 24 Aug 2020 10:58:16 +0000
Message-ID: <95692.rc475519273@nixpkgs.nixlore.dev>
In-Reply-To: <95692.rc475478162@nixpkgs.nixlore.dev>
References: <95692@nixpkgs.nixlore.dev> <95692.rc475478162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95692#discussion_r475519273
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9277,6 +9277,8 @@ in
>    mozart2-binary = callPackage ../development/compilers/mozart/binary.nix { };
>  
>    nim = callPackage ../development/compilers/nim { };
> +  nim-unwrapped = nim.unwrapped;

I listed those at the top-level so that `callPackage` feeds them back to the nim-wrapper. I did this because I want to be able to patch the stdlib from an overaly without rebuilding the compiler, just the wrapper. Not sure this is the best way to do this.
