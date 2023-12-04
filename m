From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-debug-adapter: init at 1.0.5
Date: Mon, 04 Dec 2023 12:22:40 +0000
Message-ID: <259741.rc1413797643@nixpkgs.nixlore.dev>
In-Reply-To: <259741.rc1413186180@nixpkgs.nixlore.dev>
References: <259741@nixpkgs.nixlore.dev> <259741.rc1413186180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259741#discussion_r1413797643
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perl-debug-adapter/package.nix b/pkgs/by-name/pe/perl-debug-adapter/package.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, buildNpmPackage
> +, fetchFromGitHub
> +, fetchpatch
> +, makeWrapper
> +, perl
> +# Needed if you want to use it for a perl script with dependencies.
> +, extraPerlPackages ? []

> Wouldn't it be easier to use, if this would be impure?

I was thinking about it, but it is a bit tricky to notice the `PadWalker` dependency is needed - hence the default derivation at least will work for Perl scripts without additional external dependencies. If a Nix user wants to use this LSP server with a Perl script that includes more dependencies, they can do that rather easily, and I assume they already have a `shell.nix` setup or a flake setup to inject this override in if needed. I think also the `$PERL5LIB` environment variable will still work in this case.
