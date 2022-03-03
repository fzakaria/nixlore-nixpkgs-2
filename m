From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: backport 9p-darwin to v6.2.0
Date: Thu, 03 Mar 2022 14:14:16 +0000
Message-ID: <162243.rc818696044@nixpkgs.nixlore.dev>
In-Reply-To: <162243.patch.acd6320ac3b8@nixpkgs.nixlore.dev>
References: <162243@nixpkgs.nixlore.dev> <162243.patch.acd6320ac3b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162243#discussion_r818696044
X-GitHub-Login: alyssais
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

Can we fetch this from the QEMU 9p.next tree instead? Just because it's a little more official. https://github.com/cschoenebeck/qemu/commits/9p.next
