From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Sat, 11 Mar 2023 18:50:10 +0000
Message-ID: <218870.rc1133133258@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1132625190@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1132625190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1133133258
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
> @@ -1,129 +1,116 @@
> [...]
> +{ pkgs, lib, fetchFromGitHub, llvmPackages_15
> +# For packages
> +, asdf_3_3
> +, commonLispPackagesFor
> +, lispWithPackages
> +, build-asdf-system
> +, spec ? { faslExt = "fasp"; program = "clasp"; flags = []; asdf = asdf_3_3; }
> +, packageOverrides ? (self: super: {})

Alright, I added a new funciton `withOverrides` to `abcl`, `ecl` etc. https://github.com/NixOS/nixpkgs/pull/218870/commits/dae0dca5d1c9ad4150b91c55c5f4b54430b1413c

It's not ideal still, because Lisps created by `mkDerivation` will lose their
`pkgs` after using `override`.

Let me know what you think
