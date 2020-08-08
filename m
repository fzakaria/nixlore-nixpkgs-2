From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/packetbeat: Add basic module for packetbeat
Date: Sat, 08 Aug 2020 12:48:45 +0000
Message-ID: <94862.rc467461935@nixpkgs.nixlore.dev>
In-Reply-To: <94862.rc467458109@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev> <94862.rc467458109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862#discussion_r467461935
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,185 @@
> [...]
> +    systemd.services.packetbeat = {
> +      description = "Packetbeat log shipper";
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        mkdir -p ${cfg.stateDir}/data
> +        mkdir -p ${cfg.stateDir}/logs
> +      '';
> +      serviceConfig = {

This is completely copied from the official unit, packetbeat needs to run as root because it captures packets from interfaces. I dunno if CAP_NET_ADMIN might be enough instead of having root, but this is how the official systemd unit does it.
