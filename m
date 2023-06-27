From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/reviewing-contributions: Add points about patches
Date: Tue, 27 Jun 2023 14:09:49 +0000
Message-ID: <240136.rc1243816121@nixpkgs.nixlore.dev>
In-Reply-To: <240136.patch.a0a4354a13f7@nixpkgs.nixlore.dev>
References: <240136@nixpkgs.nixlore.dev> <240136.patch.a0a4354a13f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240136#discussion_r1243816121
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/reviewing-contributions.chapter.md b/doc/contributing/reviewing-contributions.chapter.md
> @@ -62,6 +62,8 @@ Sample template for a package update review is provided below.
>  - [ ] package build on ARCHITECTURE
>  - [ ] executables tested on ARCHITECTURE
>  - [ ] all depending packages build
> +- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
> +- [ ] patches that are remotely available are fetched with `fetchpatch`

I would like to either not mention how patches should be fetched, or explain the nuances of when to use `fetchpatch` vs `fetchurl`, because I see a lot of misunderstanding about it.  (Maybe this would make more sense elsewhere in the manual, and we could link to it here.)

`fetchpatch` for when a patch is generated in response to the request for it — .patch URLs provided by GitHub, for example.  It normalises the patches so that it (hopefully) won't have a different hash the next time it's fetched, which is good, but that comes at the consequence of complexity.  One of the main downsides to `fetchpatch` is that it depends on a specific, old version of patchutils to do this normalization, and because we can't ever change that, we now have `fetchpatch2`, which uses a newer version.  Additionally, some packages that are early enough in the bootstrap chain can't use `fetchpatch`, because they are dependencies of patchutils.

So for patches that are static files (e.g. patches checked into another distro's git repo, or raw messages from a mailing list archive), it's preferable to use `fetchurl` so we aren't adding even more dependencies on the behaviour of a specific version of patchutils when we don't need to.
