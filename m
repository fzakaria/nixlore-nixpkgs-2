From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: backport 9p-darwin to v6.2.0
Date: Mon, 07 Mar 2022 14:08:09 +0000
Message-ID: <162243.rc820737496@nixpkgs.nixlore.dev>
In-Reply-To: <162243.rc818696044@nixpkgs.nixlore.dev>
References: <162243@nixpkgs.nixlore.dev> <162243.rc818696044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162243#discussion_r820737496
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

I might let this sit a day or two longer if that's okay. There was one small change as the pull request from the 9p maintainer was being review. I suspect it'll be applied to the true upstream tree rather soon and that'll be the cleanest change longevity-wise.
