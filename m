From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/peertube: update configuration
Date: Sun, 30 Oct 2022 22:46:02 +0000
Message-ID: <198724.rc1008939376@nixpkgs.nixlore.dev>
In-Reply-To: <198724.rc1008934796@nixpkgs.nixlore.dev>
References: <198724@nixpkgs.nixlore.dev> <198724.rc1008934796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198724#discussion_r1008939376
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -370,7 +377,7 @@ in {
>      systemd.services.peertube-init-db = lib.mkIf cfg.database.createLocally {
>        description = "Initialization database for PeerTube daemon";
>        after = [ "network.target" "postgresql.service" ];
> -      wantedBy = [ "multi-user.target" ];
> +      requires = [ "postgresql.service" ];

Checking with nixos test and local virtual machine.I checked work using nixos test and on a local virtual machine.
