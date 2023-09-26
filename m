From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ast-grep: 11.1 -> 12.2
Date: Tue, 26 Sep 2023 15:30:44 +0000
Message-ID: <257385.rc1337408901@nixpkgs.nixlore.dev>
In-Reply-To: <257385.patch.a6f750c23e58@nixpkgs.nixlore.dev>
References: <257385@nixpkgs.nixlore.dev> <257385.patch.a6f750c23e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257385#discussion_r1337408901
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ast-grep/default.nix b/pkgs/development/tools/misc/ast-grep/default.nix
> @@ -25,6 +25,10 @@ rustPlatform.buildRustPackage rec {
>    checkFlags = [
>      # disable flaky test
>      "--skip=test::test_load_parser_mac"
> +
> +    # BUG: Broke by 0.12.1 update (https://github.com/NixOS/nixpkgs/pull/256548)
> +    # Please check if this is fixed in future updates of the package
> +    "--skip=verify::test_case::tests::test_unmatching_id"

It looks like upstream already fixed the issue a few days ago, but has not yet made a new release with the fix. Once they do, we should be able to update this PR for the new release and this flag should be removed.

https://github.com/ast-grep/ast-grep/commit/b8bdffb5882a37caedf56f278b3a7d90a6401ab7
