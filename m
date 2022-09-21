From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Pantheon: libsoup_3 build fixes
Date: Wed, 21 Sep 2022 03:11:37 +0000
Message-ID: <192174.rc975994088@nixpkgs.nixlore.dev>
In-Reply-To: <192174.patch.a7e2e05b6d67@nixpkgs.nixlore.dev>
References: <192174@nixpkgs.nixlore.dev> <192174.patch.a7e2e05b6d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192174#discussion_r975994088
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/elementary-calendar/default.nix b/pkgs/desktops/pantheon/apps/elementary-calendar/default.nix
> @@ -32,6 +33,19 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/elementary/calendar/commit/62c20e5786accd68b96c423b04e32c043e726cac.patch";
> +      sha256 = "sha256-xatxoSwAIHiUA03vvBdM8HSW27vhPLvAxEuGK0gLiio=";
> +    })
> +
> +    # Workaround for showing date numbers (TODO: should try to fix upstream)
> +    # https://github.com/elementary/calendar/issues/756#issuecomment-1252400047
> +    ./partly-revert-pr-301.patch

Actually I am not sure why this is regressed :disappointed:

---

Edit: If you find this page with some googling, the issue is https://github.com/elementary/calendar/issues/761
