From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Mon, 09 Nov 2020 15:00:38 +0000
Message-ID: <102763.rc519878217@nixpkgs.nixlore.dev>
In-Reply-To: <102763.patch.a63c72212cb6@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev> <102763.patch.a63c72212cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#discussion_r519878217
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -1,8 +1,10 @@
> -{ lib, stdenv
> +{ lib, stdenv, darwin
>  , fetchgit, fetchFromGitHub, fetchurl
>  , writeShellScript, runCommand, which
>  , rustPlatform, jq, nix-prefetch-git, xe, curl, emscripten
>  , callPackage
> +, enableShared ? true
> +, enableStatic ? false

`enableShared` what? Not really clear what that means.

Do we need both options? Why is it configurable?
