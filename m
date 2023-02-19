From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Migrate all Rust packages to `importCargoLock`
Date: Sun, 19 Feb 2023 18:35:35 +0000
Message-ID: <217084.rc1111298761@nixpkgs.nixlore.dev>
In-Reply-To: <217084.patch.8cef35b0fd46@nixpkgs.nixlore.dev>
References: <217084@nixpkgs.nixlore.dev> <217084.patch.8cef35b0fd46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217084#discussion_r1111298761
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs b/maintainers/scripts/convert-to-import-cargo-lock/src/main.rs
> @@ -0,0 +1,246 @@
> [...]
> +        if let Some(hash) = hashes.get(original_url) {
> +            git_dependencies.push((
> +                format!("{}-{}", package.name, package.version),
> +                hash.clone(),
> +            ));
> +
> +            continue;
> +        }

This needs to deduplicate at the local level as well, as `importCargoLock` instructs users to use the first dependency per shared repo -- we currently add duplicate `outputHashes` entries for no good reason.
