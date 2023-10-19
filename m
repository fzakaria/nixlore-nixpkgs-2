From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbangla-keyboard: 2.0.0 -> unstable-2023-07-21; add fcitx5 support
Date: Thu, 19 Oct 2023 17:22:02 +0000
Message-ID: <258314.rc1365885273@nixpkgs.nixlore.dev>
In-Reply-To: <258314.rc1365876604@nixpkgs.nixlore.dev>
References: <258314@nixpkgs.nixlore.dev> <258314.rc1365876604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258314#discussion_r1365885273
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7041,6 +7041,8 @@ with pkgs;
>        protobuf = pkgs.protobuf3_21.overrideDerivation (_: { stdenv = clangStdenv; });
>      };
>  
> +    openbangla-keyboard = libsForQt5.callPackage ../applications/misc/openbangla-keyboard { withIbusSupport = true; };
> +

This is in the `ibus-engines` scope, i.e.
I removed `openbangla-keyboard` from top-level, added throws alias for that, and added two new packages (`ibus-engines.openbangla-keyboard` and `fcitx5-openbangla-keyboard`).

I see there's a discrepancy with how ibus and fcitx5 handle their packages, but I didn't want to create a pattern that's never been seen before in nixpkgs.
