From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/desktop-manager/none: add option to run XDG autostart files
Date: Sun, 17 Apr 2022 10:42:54 +0000
Message-ID: <127367.rc851737207@nixpkgs.nixlore.dev>
In-Reply-To: <127367.rc851736944@nixpkgs.nixlore.dev>
References: <127367@nixpkgs.nixlore.dev> <127367.rc851736944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127367#discussion_r851737207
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

Also, maybe defaulting to false here is better anyway because I am not sure if people expect to having an auto start manager even when they don't use a a desktop manager. For the people that needs this functionality they can always enable it manually.
