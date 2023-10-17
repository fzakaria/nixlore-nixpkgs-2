From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fetchers: Add `fetchDebianPatch`
Date: Tue, 17 Oct 2023 17:24:58 +0000
Message-ID: <252225.rc1362511603@nixpkgs.nixlore.dev>
In-Reply-To: <252225.rc1347322119@nixpkgs.nixlore.dev>
References: <252225@nixpkgs.nixlore.dev> <252225.rc1347322119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252225#discussion_r1362511603
X-GitHub-Login: nicoonoclaste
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

To be clear, I added that warning as a matter of correctness, but any patch is very likely to remain available if it's fetched from a package version that's in a stable Debian release.

In practice, I doubt `fetchDebianPatch` is going to be a significant cause of instability, and I agree the correct solution is probably to make tarball-mirror apply to current NixOS releases (in that it solves the entire class of problem, and doesn't negatively impact developers or users)

@Artturin By “mirror the patches,” did you mean through `tarball-mirror.nix` or by manually copying the patch files into the repo?
