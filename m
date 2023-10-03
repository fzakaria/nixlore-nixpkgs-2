From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ast-grep: 11.1 -> 12.2
Date: Tue, 03 Oct 2023 06:55:21 +0000
Message-ID: <257385.rc1343590463@nixpkgs.nixlore.dev>
In-Reply-To: <257385.patch.e2484fe737e7@nixpkgs.nixlore.dev>
References: <257385@nixpkgs.nixlore.dev> <257385.patch.e2484fe737e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257385#discussion_r1343590463
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
> @@ -25,6 +25,13 @@ rustPlatform.buildRustPackage rec {
>    checkFlags = [
>      # disable flaky test
>      "--skip=test::test_load_parser_mac"
> +
> +    # BUG: Broke by 0.12.1 update (https://github.com/NixOS/nixpkgs/pull/256548)
> +    # Please check if this is fixed in future updates of the package
> +    "--skip=verify::test_case::tests::test_unmatching_id"
> +  ] ++ lib.optionals (stdenv.isDarwin || stdenv.isAarch64) [

```suggestion
  ] ++ lib.optionals (with stdenv.hostPlatform; (isDarwin && isx86_64) || (isLinux && isAarch64)) [
```
