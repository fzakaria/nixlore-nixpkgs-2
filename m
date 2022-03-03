From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: backport 9p-darwin to v6.2.0
Date: Thu, 03 Mar 2022 14:26:43 +0000
Message-ID: <162243.rc818708284@nixpkgs.nixlore.dev>
In-Reply-To: <162243.rc818696044@nixpkgs.nixlore.dev>
References: <162243@nixpkgs.nixlore.dev> <162243.rc818696044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162243#discussion_r818708284
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -88,14 +88,29 @@ stdenv.mkDerivation rec {
> [...]
> +    #
> +    # QEMU upstream does not demand compatibility to pre-10.13, so 9p-darwin
> +    # support on nixrequires utimensat fallback. The final commit in this patch
> +    # set (f787ff6c128da93c2fd2ae92add20617a9941b48) was removed during the
> +    # process of upstreaming this functionality, and will still be needed in nix
> +    # until the macOS SDK reaches 10.13+.
> +    (fetchpatch {
> +      url = "https://github.com/willcohen/qemu/compare/v6.2.0..f787ff6c128da93c2fd2ae92add20617a9941b48.diff";

Not entirely. Most of the patches will apply cleanly, but `meson.build` in the final commit conflicts when you go all the way back to 6.2.0. I know that 9p.next has other changes brewing, so depending on how that pull is eventually organized, a few other commits MAY break. Either way, the conflict commits will need to be modified, plus the utimensat fallback.

To get it as clean as possible, I suppose we could pull all but those last two commits from 9p.next, and then just have these final ones come from my fork. I'm also happy to just have the upstream commits be upstream, and then we check in these last two as patch files here, but based on some perusal of other PRs it seems like (and correct me if I'm wrong!) fetchpatch is preferred to filling up this repo with extra checked-in files.
