From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 20 Jul 2020 11:17:39 +0000
Message-ID: <92106.rc457290986@nixpkgs.nixlore.dev>
In-Reply-To: <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r457290986
X-GitHub-Login: aanderse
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

Isn't this `false` by default?
