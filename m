From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safecloset: init at 1.3.0
Date: Wed, 23 Aug 2023 20:40:52 +0000
Message-ID: <250860.rc1303519308@nixpkgs.nixlore.dev>
In-Reply-To: <250860.rc1303463184@nixpkgs.nixlore.dev>
References: <250860@nixpkgs.nixlore.dev> <250860.rc1303463184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250860#discussion_r1303519308
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/safecloset/default.nix b/pkgs/applications/misc/safecloset/default.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, stdenv
> +, darwin
> +, xorg

Well, the main reason is that the Xorg packages are not updated in lockstep anymore, and so they are eligible to be moved to top-level.

However, 
- this migration never happened, by lack of time and because it breaks nothing (yet)
- older aliases as `x11` and `xlibsWrapper` were effectively removed, even if they were basically the same thing;
- because of dreadful splicing (or any similar dark magic), such `xorg` indirection was discouraged.

I prefer to be explicit, because `with xorg; [ . . . ]` is morally equivalent to `with pkgs; [ . . . ]` to me.
