From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Sun, 18 Jun 2023 21:32:01 +0000
Message-ID: <216003.rc1233384899@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215047214@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215047214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1233384899
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,56 @@
> +{ lib, fetchFromGitHub, cmake, curl, xorg, avahi, qtbase, qttools, libei ? null, libportal,
> +  mkDerivation, pkg-config, openssl, wrapGAppsHook,
> +  avahiWithLibdnssdCompat ? avahi.override { withLibdnssdCompat = true; },
> +  fetchpatch
> +}:

> Customize avahi as you are doing should be done in top-level `all-packages.nix`.

I think the point of this idiom (it comes from the `barrier` derivation, so I can't say for sure) is to indicate that the derivation _depends_ on having libdnssd compat and won't work without it — so this is a way to indicate that in the derivation. That seems like a worthy goal to me, and I'm not sure how to indicate it otherwise.

> `xorg.????` is deprecated. Use the X tools directly.

How should I refer to e.g. `xorg.libXext` now? It doesn't exist at the top level, and this package won't build without it. Is it somewhere else in the package hierarchy? I'm not sure I understand what you mean by ‘use the X tools directly’ — I think that's what I'm doing here by adding them directly as dependencies.
