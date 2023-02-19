From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Migrate all Rust packages to `importCargoLock`
Date: Sun, 19 Feb 2023 14:52:21 +0000
Message-ID: <217084.rc1111253151@nixpkgs.nixlore.dev>
In-Reply-To: <217084.patch.8cef35b0fd46@nixpkgs.nixlore.dev>
References: <217084@nixpkgs.nixlore.dev> <217084.patch.8cef35b0fd46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217084#discussion_r1111253151
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs b/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs
> @@ -0,0 +1,246 @@
> [...]
> +        return Ok(());
> +    }
> +
> +    let mut src = PathBuf::from(
> +        String::from_utf8(
> +            Command::new("nix-build")
> +                .arg("-A")
> +                .arg(format!("{attr}.src"))

Note that this doesn't respect `cargoPatches` and can break builds due to mismatch in `Cargo.lock` ([example](https://github.com/winterqt/nixpkgs/tree/b2045f8adb5b836eaee7740d310e6c15a00eda24/pkgs/games/eidolon/default.nix)), but this can probably be fixed manually and not be included in the script
```console
$ rg 'cargoPatches =' | wc -l
50
```
