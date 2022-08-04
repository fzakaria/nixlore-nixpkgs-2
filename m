From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: 1.0.5 -> 1.0.6
Date: Thu, 04 Aug 2022 03:51:06 +0000
Message-ID: <184522.rc937322522@nixpkgs.nixlore.dev>
In-Reply-To: <184522.rc935336810@nixpkgs.nixlore.dev>
References: <184522@nixpkgs.nixlore.dev> <184522.rc935336810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184522#discussion_r937322522
X-GitHub-Login: jian-lin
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

> each path triggers the next

Could you elaborate it a bit? From the manual, path units can only trigger other kinds of units.

I also have tried another idea: `foo.path` and `bar.path` both trigger `foobar.service`, and `foobar.service` has `ConditionPathExists=/path/to/foo` and `ConditionPathExists=/path/to/bar`. This doesn't work because when only `foo` path exits, `foo.path` triggers `foobar.service`, but `foobar.service` fails because `bar` path doesn't exist, then `foo.path` triggers `foobar.service` again and finally reaches rate limit, and `foo.path` is stopped.
