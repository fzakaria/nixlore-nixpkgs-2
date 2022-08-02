From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: 1.0.5 -> 1.0.6
Date: Tue, 02 Aug 2022 19:53:45 +0000
Message-ID: <184522.rc935972129@nixpkgs.nixlore.dev>
In-Reply-To: <184522.rc935336810@nixpkgs.nixlore.dev>
References: <184522@nixpkgs.nixlore.dev> <184522.rc935336810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184522#discussion_r935972129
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

would much prefer if this was a list (and renamed to `devices`). `concatStringsSep ":" devices` is a very small change to the module that makes the interface a lot nicer to use. if our goal was *not* to provide quality of life improvements we wouldn't need to have this option around at all.
