From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ast-grep: 11.1 -> 12.2
Date: Tue, 03 Oct 2023 06:53:26 +0000
Message-ID: <257385.rc1343588539@nixpkgs.nixlore.dev>
In-Reply-To: <257385.patch.e2484fe737e7@nixpkgs.nixlore.dev>
References: <257385@nixpkgs.nixlore.dev> <257385.patch.e2484fe737e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257385#discussion_r1343588539
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
> @@ -25,6 +25,13 @@ rustPlatform.buildRustPackage rec {
> [...]
>      "--skip=test::test_load_parser_mac"
> +
> +    # BUG: Broke by 0.12.1 update (https://github.com/NixOS/nixpkgs/pull/256548)
> +    # Please check if this is fixed in future updates of the package
> +    "--skip=verify::test_case::tests::test_unmatching_id"
> +  ] ++ lib.optionals (stdenv.isDarwin || stdenv.isAarch64) [
> +    "--skip=test::test_load_parser"
> +    "--skip=test::test_register_lang"

```suggestion
    # x86_64-darwin: source/benches/fixtures/json-mac.so\' (no such file), \'/private/tmp/nix-build-.../source/benches/fixtures/json-mac.so\' (mach-o file, but is an incompatible architecture (have \'arm64\', need \'x86_64h\' or \'x86_64\'))" })
    # aarch64-linux: /build/source/benches/fixtures/json-linux.so: cannot open shared object file: No such file or directory"
    "--skip=test::test_load_parser"
    "--skip=test::test_register_lang"
```
