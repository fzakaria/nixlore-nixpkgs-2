From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fetchers: Add `fetchDebianPatch`
Date: Thu, 05 Oct 2023 12:26:23 +0000
Message-ID: <252225.rc1347342438@nixpkgs.nixlore.dev>
In-Reply-To: <252225.rc1347322119@nixpkgs.nixlore.dev>
References: <252225@nixpkgs.nixlore.dev> <252225.rc1347322119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252225#discussion_r1347342438
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -82,6 +82,53 @@ Note that because the checksum is computed after applying these effects, using o
> [...]
> +}
> +```
> +
> +Patches are fetched from `sources.debian.org`, and so must come from a
> +package version that was uploaded to the Debian archive.  Packages may
> +be removed from there once that specific version isn't in any suite
> +anymore (stable, testing, unstable, etc.), so maintainers should use
> +`copy-tarballs.pl` to archive the patch if it needs to be available

Turns out that this is only run against a very old NixOS: https://github.com/NixOS/nixos-org-configurations/blob/6008c5d9f653932d11a66d653f582d18591f76c4/modules/tarball-mirror.nix#L14

Which raises the question if it's not better to just vendor the patches here given that there are very few people only with access to said bucket.
