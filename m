From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/desktop-manager/none: add option to run XDG autostart files
Date: Sun, 17 Apr 2022 10:40:42 +0000
Message-ID: <127367.rc851736944@nixpkgs.nixlore.dev>
In-Reply-To: <127367.patch.45ba086ea531@nixpkgs.nixlore.dev>
References: <127367@nixpkgs.nixlore.dev> <127367.patch.45ba086ea531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127367#discussion_r851736944
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/none.nix b/nixos/modules/services/x11/desktop-managers/none.nix
> @@ -1,7 +1,46 @@
> [...]
> -    [ { name = "none";
> -        start = "";
> -      }
> -    ];
> +  options = {
> +    services.xserver.desktopManager.runXdgAutostartIfNone = mkOption {
> +      type = types.bool;
> +      default = true;

For all people that already uses something else (e.g.: `dex`), having this a default can end up the service being started twice right?

If so, I think it is better to either leave this option as false by default or to have an entry in the release notes. Actually an entry on the release notes is good even if this option is leave as default for false to help discovery.
