From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Wed, 25 Jan 2023 14:39:33 +0000
Message-ID: <192197.rc1086724077@nixpkgs.nixlore.dev>
In-Reply-To: <192197.rc1086657274@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev> <192197.rc1086657274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#discussion_r1086724077
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -6,9 +6,8 @@
>  , nixosTests
>  # Used by the NixOS module:
>  , isNixOS ? false
> -
>  , enableXWayland ? true, xorg
> -, systemdSupport ? stdenv.isLinux
> +, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd

It also has no compile time dependency on systemd after. That's just passed in for eval.
