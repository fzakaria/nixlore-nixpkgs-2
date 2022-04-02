From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.58.1 -> 1.59.0
Date: Sat, 02 Apr 2022 23:17:29 +0000
Message-ID: <161726.c1086740521@nixpkgs.nixlore.dev>
In-Reply-To: <161726@nixpkgs.nixlore.dev>
References: <161726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161726#issuecomment-1086740521
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says dc93e10397b6efadefe58fe0a74925595d273d75 `rust: 1.58.1 -> 1.59.0` broke `rustfmt` in `staging` and `staging-next`:

```
$ nix build -f. rustfmt
...
rustfmt> Mismatch at src/ignore_path.rs:37:
rustfmt>      #[nightly_only_test]
rustfmt>      #[test]
rustfmt>      fn test_ignore_path_set() {
rustfmt> -        use std::path::{Path, PathBuf};
rustfmt>          use crate::config::{Config, FileName};
rustfmt>          use crate::ignore_path::IgnorePathSet;
rustfmt> +        use std::path::{Path, PathBuf};
rustfmt>
rustfmt>          let config =
rustfmt>              Config::from_toml(r#"ignore = ["foo.rs", "bar_dir/*"]"#, Path::new("")).unwrap();
rustfmt> test test::self_tests ... FAILED
```
