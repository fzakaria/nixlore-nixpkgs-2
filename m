From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: Fix compilation w/ newer glib/gcc
Date: Sat, 25 Mar 2023 13:00:51 +0000
Message-ID: <220751.rc1148365099@nixpkgs.nixlore.dev>
In-Reply-To: <220751.rc1148363930@nixpkgs.nixlore.dev>
References: <220751@nixpkgs.nixlore.dev> <220751.rc1148363930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220751#discussion_r1148365099
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -74,6 +75,34 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://github.com/Gnucash/gnucash/commit/ce3447e6ea8b2f734b24a2502e865ebbbc21aaaa.patch";
> +      sha256 = "sha256-mfPs/5rkCamihE0z1SRoX0tV4FNPkKUGd1T6iaCwy7E=";
> +    })
> +    # "Fix crashes in test-engine on Arch Linux."
> +    # Also fixes the same crashes in nixpkgs.
> +    (fetchpatch2 {
> +      url = "https://github.com/Gnucash/gnucash/commit/1020bde89c77f70cee6cc8181ead96e8fade47aa.patch";
> +      sha256 = "sha256-JCWm3M8hdgAwjuhLbFRN4Vk3BQqpn0FUwHk6Kg5Qa7Q=";

guess it does, and anything but `hash` seems to be the old way of specifying the hash in fetchurl.  I'll clean it up when i i find some time
