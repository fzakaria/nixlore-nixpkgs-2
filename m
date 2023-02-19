From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Migrate all Rust packages to `importCargoLock`
Date: Sun, 19 Feb 2023 14:58:35 +0000
Message-ID: <217084.rc1111255681@nixpkgs.nixlore.dev>
In-Reply-To: <217084.rc1111253151@nixpkgs.nixlore.dev>
References: <217084@nixpkgs.nixlore.dev> <217084.rc1111253151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217084#discussion_r1111255681
X-GitHub-Login: winterqt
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

Ah, will make it skip those and rerun. I naively assumed/forgot that my check of "is there a vendored Cargo.lock already" would(n't) be sufficient.
