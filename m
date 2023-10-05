From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fetchers: Add `fetchDebianPatch`
Date: Thu, 05 Oct 2023 19:02:21 +0000
Message-ID: <252225.rc1347853968@nixpkgs.nixlore.dev>
In-Reply-To: <252225.rc1347322119@nixpkgs.nixlore.dev>
References: <252225@nixpkgs.nixlore.dev> <252225.rc1347322119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252225#discussion_r1347853968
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

> Vendoring all the patches is not OK because of the size of the repo

I'd prefer a slightly larger tarball over unstable hashes. Also, the patches we're talking about are only a small fraction of all patches applied somewhere in nixpkgs. Finally, I wouldn't even expect the size of an average patch to matter much in comparison with to every checked in Cargo.lock, node-packages.nix, yarn.lock etc..
