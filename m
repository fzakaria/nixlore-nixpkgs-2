From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Thu, 06 Apr 2023 22:10:16 +0000
Message-ID: <189099.rc1160296818@nixpkgs.nixlore.dev>
In-Reply-To: <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev> <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#discussion_r1160296818
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -229,39 +229,13 @@ in
> [...]
> -            sleep-inactive-battery-timeout=0
> -          ''}
> -        '';
> +    programs.dconf.profiles.gdm.databases = [ "${gdm}/share/gdm/greeter-dconf-defaults" ] ++ lib.lists.optional cfg.gdm.autoSuspend {
> +      org.gnome.settings-daemon.plugins.power = {
> +        sleep-inactive-ac-type = "nothing";
> +        sleep-inactive-battery-type = "nothing";
> +        sleep-inactive-ac-timeout = 0;

I wonder if we should require an explicit integer type (eg. `lib.gvariant.mkInt`). For example, `org.gnome.desktop.session`’s `idle-delay` requires `uint32` and people regularly trip on it, passing it a Nix number in home-manager, which implicitly gets turned into an int.

Alternative would be making the dconf module internal and creating a separate GSettings module that would also perform validation against schema.
