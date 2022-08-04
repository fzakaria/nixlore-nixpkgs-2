From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: 1.0.5 -> 1.0.6
Date: Thu, 04 Aug 2022 13:00:50 +0000
Message-ID: <184522.rc937752242@nixpkgs.nixlore.dev>
In-Reply-To: <184522.rc935336810@nixpkgs.nixlore.dev>
References: <184522@nixpkgs.nixlore.dev> <184522.rc935336810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184522#discussion_r937752242
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/kanata.nix b/nixos/modules/services/hardware/kanata.nix
> @@ -10,7 +10,7 @@ let
>        device = mkOption {
>          type = types.str;
>          example = "/dev/input/by-id/usb-0000_0000-event-kbd";
> -        description = "Path to the keyboard device.";
> +        description = "Path(s) to the keyboard device.";

> Could you elaborate it a bit? From the manual, path units can only trigger other kinds of units.

path units are units. if `a.path` has `Unit=b.path` and `b.path` has `Unit=kanata.service` both conditions must be fulfilled to start kanata. we've verified this works, both if `a.path` triggers first and if `b.path` would trigger first. all it needs to work properly is the service we finally want to trigger to be a oneshot service and to always exit successfully, otherwise it won't be restarted properly.
