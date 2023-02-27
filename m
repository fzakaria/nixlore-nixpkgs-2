From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {matrix-synapse-tools.matrix-synapse-diskspace-janitor,nixos/matrix-synapse-diskspace-janitor}: init
Date: Mon, 27 Feb 2023 16:22:34 +0000
Message-ID: <218145.rc1118981254@nixpkgs.nixlore.dev>
In-Reply-To: <218145.patch.65e1e95e1f59@nixpkgs.nixlore.dev>
References: <218145@nixpkgs.nixlore.dev> <218145.patch.65e1e95e1f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218145#discussion_r1118981254
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,6 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      synapse-diskspace-janitor = 400; # TODO: change to next sequential before merge!!!!!!!!!!!!!

I don't think this is needed: it doesn't look like this service manages a lot of state files, so you should use systemd `DynamicUser` mechanism and let systemd deals with uid/gids.
