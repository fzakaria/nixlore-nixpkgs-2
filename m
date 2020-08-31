From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.18.0 -> 0.19.0
Date: Mon, 31 Aug 2020 13:13:12 +0000
Message-ID: <96180.rc480120485@nixpkgs.nixlore.dev>
In-Reply-To: <96180.patch.7179b10f142a@nixpkgs.nixlore.dev>
References: <96180@nixpkgs.nixlore.dev> <96180.patch.7179b10f142a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96180#discussion_r480120485
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -54,27 +70,24 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
> +  LIBCLANG_PATH = "${llvmPackages_10.libclang}/lib";
>  
> -  # Please check if this is still needed when updating.
> -  # Exlude tests for sequoia-store, they often error with 'Too many open files' Hydra.
> -  CARGO_TEST_ARGS = " --all --exclude sequoia-store";
> +  # Sometimes, tests fail on CI (ofborg) & hydra without this
> +  CARGO_TEST_ARGS = "--exclude sequoia-store";

```suggestion
  CARGO_TEST_ARGS = "--workspace --exclude sequoia-store";
```

According to [cargo docs](https://doc.rust-lang.org/cargo/commands/cargo-test.html), `--exclude` must be used with `--workspace` (even though it runs exactly the same tests for me regardless).
