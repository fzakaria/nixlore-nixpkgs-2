From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Thu, 05 Jan 2023 23:08:11 +0000
Message-ID: <209063.rc1062969914@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062968882@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062968882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1062969914
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -284,21 +282,63 @@ in
> [...]
> +        mpfr = makeStaticLibrariesAndMark super.mpfr;
> +        libmpc = makeStaticLibrariesAndMark super.libmpc;
> +        isl = makeStaticLibrariesAndMark super.isl_0_20;
> +        # Use a deterministically built compiler
> +        # see https://github.com/NixOS/nixpkgs/issues/108475 for context
> +        reproducibleBuild = true;
> +        profiledCompiler = false;
> +      };

There is no need for this hack if we're building gcc twice -- you should remove it from stage3 as well (github won't let me make a ```suggestion for that one).
