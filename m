From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Sat, 11 Mar 2023 14:00:30 +0000
Message-ID: <218870.rc1133087987@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1132625190@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1132625190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1133087987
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

I read some code of `python-modules` and `lua-modules` and come up with something that looks cleaner (at least to me)

See commit ~[4f0e2a2](https://github.com/NixOS/nixpkgs/pull/218870/commits/4f0e2a2fb0aeb4f4abd7d5c58ba7fd4aa0b59364)~  ~a8fde00~ ~74184236a5d3aefd4e522644dd896fce0c478d40~ 84eea85ad99ac2dd4c30d22dc32004888ea73b03
