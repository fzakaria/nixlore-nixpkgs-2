From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Tue, 20 Jun 2023 02:47:50 +0000
Message-ID: <216003.rc1234675347@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215047214@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215047214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1234675347
X-GitHub-Login: AndersonTorres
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

> That seems like a worthy goal to me, and I'm not sure how to indicate it otherwise.

It should be done outside the `default.nix`. More precisely, in the `callPackage` you wrote in all-packages.nix.

The expression inside default.nix shall be generalistic, and indeed "design patterns" like `package ? defaultValue` are discouraged.

>  How should I refer to e.g. xorg.libXext now?

It is automagically exported to the top level. You should declare them explicitly, as inputs.
