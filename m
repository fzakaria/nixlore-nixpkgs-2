From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce consistent formatting in maintainer list
Date: Sun, 15 Jan 2023 00:01:00 +0000
Message-ID: <210786.rc1070457669@nixpkgs.nixlore.dev>
In-Reply-To: <210786.rc1070456563@nixpkgs.nixlore.dev>
References: <210786@nixpkgs.nixlore.dev> <210786.rc1070456563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210786#discussion_r1070457669
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/format-maintainer-list/src/main.rs b/maintainers/scripts/format-maintainer-list/src/main.rs
> @@ -0,0 +1,153 @@
> [...]
> +    )
> +    .unwrap()
> +    .into_iter()
> +    .collect();
> +
> +    list.sort_by_cached_key(|m| m.0.to_lowercase());
> +
> +    println!("{PRELUDE}");

Can `println!` invocations reuse the same lock, though? I'm assuming we'd just use `write!` with a locked stdout handle?
