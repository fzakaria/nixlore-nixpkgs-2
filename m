From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Mon, 09 Nov 2020 18:29:08 +0000
Message-ID: <102763.rc520027133@nixpkgs.nixlore.dev>
In-Reply-To: <102763.rc519878217@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev> <102763.rc519878217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#discussion_r520027133
X-GitHub-Login: NickHu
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

If you're building static, maybe you want to not have the shared libraries - configurable by this flag

I didn't make up this convention, if you grep for `enableShared` in nixpkgs you'll find plenty of occurrences
