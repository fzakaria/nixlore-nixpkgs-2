From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 24 Aug 2023 05:18:51 +0000
Message-ID: <237439.rc1303814030@nixpkgs.nixlore.dev>
In-Reply-To: <237439.r1592784087@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.r1592784087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1303814030
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/check-references/src/main.rs b/pkgs/test/by-name/check-references/src/main.rs
> @@ -0,0 +1,160 @@
> [...]
> +        return Ok(());
> +    }
> +
> +    if file.extension() != Some(&OsStr::new("nix")) {
> +        return Ok(());
> +    }
> +
> +    let rel_file = file.strip_prefix(&pkg_dir).unwrap();

I tried running this tool on `pkgs/development/compilers/gcc/` at current nixpkgs `master`, commit e9b86d7b8b0b68bcb4dcf6770ed2e85652b0594e and got this error:

```
$ RUST_BACKTRACE=1 ~/result/bin/check-references pkgs/development/compilers/gcc/
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: StripPrefixError(())', src/main.rs:80:48
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: check_references::check_path
   4: check_references::check_path
   5: check_references::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
```
