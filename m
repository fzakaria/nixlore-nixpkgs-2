From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Wed, 25 Jan 2023 13:43:44 +0000
Message-ID: <192197.rc1086657274@nixpkgs.nixlore.dev>
In-Reply-To: <192197.patch.42815b4a0ca4@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev> <192197.patch.42815b4a0ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#discussion_r1086657274
X-GitHub-Login: SuperSandro2000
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

Why do we have an extra systemd here?
The package had no direct dependency on the systemd package before.
Also after looking at meta.platforms this resolves to always be true. Going to change this to just ``true``.
