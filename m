From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Mon, 14 Aug 2023 16:12:57 +0000
Message-ID: <240989.rc1293685870@nixpkgs.nixlore.dev>
In-Reply-To: <240989.rc1289990087@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.rc1289990087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1293685870
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -29,14 +28,14 @@ in
>  
>      finalPackage = mkOption {
>        type = types.package;
> -      readOnly = true;

Not anymore, the `hidpiXWayland` flag was just removed and `nvidiaPatches` renamed to `enableNvidiaPatches`.

In the current state, the Hyprland module is only guaranteed to be usable with the Hyprland package from the same branch. For example, because of the recent flag updates, we can't use the 23.05 module with the package from the unstable channel anymore.

This would however be possible if we allowed users to set directly the `finalPackage` option.
