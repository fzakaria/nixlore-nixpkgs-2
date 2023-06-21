From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Wed, 21 Jun 2023 13:14:48 +0000
Message-ID: <216003.rc1236983532@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215047214@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215047214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1236983532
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

Oh!  I guess there's some magic in `callPackage`?  There's no `libXext` at top level of nixpkgs, which confused me:
```
$ nix-instantiate '<nixpkgs>' -A libXext
error: attribute 'libXext' in selection path 'libXext' not found
       Did you mean one of libdex, libnet, librest or libseat?
```
Is this documented somewhere?
