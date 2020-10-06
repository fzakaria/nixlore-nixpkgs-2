From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add realtime-scheduling option
Date: Tue, 06 Oct 2020 07:15:59 +0000
Message-ID: <99697.rc500054403@nixpkgs.nixlore.dev>
In-Reply-To: <99697.rc500029093@nixpkgs.nixlore.dev>
References: <99697@nixpkgs.nixlore.dev> <99697.rc500029093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99697#discussion_r500054403
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -68,6 +68,38 @@ in
>        core-shell.enable = mkEnableOption "GNOME Shell services";
>        core-utilities.enable = mkEnableOption "GNOME core utilities";
>        games.enable = mkEnableOption "GNOME games";
> +
> +      experimental-features = {

The options above mimic the element names for GNOME OS from gnome-build-meta. The actual dconf key this setting operates on is `/org/gnome/mutter/experimental-features`, and they just throw whatever  feature in there. In the future it would be nice to have https://github.com/NixOS/nixpkgs/issues/54150 to extend with more experimental-feature options. (though I do see how it's named similar to how nix has experimental-features). I just happened to group it in services.gnome3 because that namespace made the most sense.

Though, you're correct we mix casing for options. But for these ones it would be really ugly to read in camel.
