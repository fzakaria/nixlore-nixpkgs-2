From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Tue, 27 Jun 2023 22:30:56 +0000
Message-ID: <216003.rc1244436594@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215047214@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215047214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1244436594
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

I guess this is something to do with `pkgs/top-level/splice.nix` — but I couldn't find any documentation or commentary indicating that `xorg` is deprecated.  Maybe we should document this in the manual/source, or throw a warning on use of `xorg`?
