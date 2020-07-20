From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 20 Jul 2020 22:44:22 +0000
Message-ID: <92106.rc457733039@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc457290986@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc457290986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r457733039
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -100,56 +115,180 @@ in
> [...]
> -        name = "transmission";
>          group = cfg.group;
>          uid = config.ids.uids.transmission;
>          description = "Transmission BitTorrent user";
> -        home = homeDir;
> -        createHome = true;
> +        home = stateDir;
> +        createHome = false;

Yes, thanks.
