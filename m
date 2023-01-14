From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce consistent formatting in maintainer list
Date: Sat, 14 Jan 2023 23:59:46 +0000
Message-ID: <210786.rc1070457490@nixpkgs.nixlore.dev>
In-Reply-To: <210786.rc1070456477@nixpkgs.nixlore.dev>
References: <210786@nixpkgs.nixlore.dev> <210786.rc1070456477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210786#discussion_r1070457490
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/format-maintainer-list/src/main.rs b/maintainers/scripts/format-maintainer-list/src/main.rs
> @@ -0,0 +1,153 @@
> [...]
> +
> +    println!("{PRELUDE}");
> +
> +    println!("{{");
> +
> +    for (name, info) in list {
> +        if info.github.is_some() ^ info.github_id.is_some() {
> +            eprintln!("ERROR: {name} only has one of github and githubId, when both are required.");

Yup, this was never refactored from another case where it looped over the entire file before quitting. No clue why I didn't make it panic after switching it, thanks.
