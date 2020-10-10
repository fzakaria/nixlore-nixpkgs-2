From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Sat, 10 Oct 2020 14:36:44 +0000
Message-ID: <92621.rc502797111@nixpkgs.nixlore.dev>
In-Reply-To: <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r502797111
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,101 @@
> [...]
> +      description = "Navidrome Music Server and Streamer compatible with Subsonic/Airsonic";
> +      after = [ "remote-fs.target" "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment = {
> +        ND_CONFIGFILE = configFile;
> +      };
> +      serviceConfig = {
> +        ExecStart = "${pkgs.navidrome}/bin/navidrome";

It would be nice to have the pkg configurable, to be able to use a version from unstable, for example.
