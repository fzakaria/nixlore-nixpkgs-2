From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microbin: add service
Date: Mon, 25 Sep 2023 14:43:42 +0000
Message-ID: <251996.rc1335994945@nixpkgs.nixlore.dev>
In-Reply-To: <251996.patch.800933011244@nixpkgs.nixlore.dev>
References: <251996@nixpkgs.nixlore.dev> <251996.patch.800933011244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251996#discussion_r1335994945
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/microbin.nix b/nixos/modules/services/web-apps/microbin.nix
> @@ -0,0 +1,99 @@
> [...]
> +      MICROBIN_BIND = mkDefault "0.0.0.0";
> +      MICROBIN_DISABLE_TELEMETRY = mkDefault true;
> +      MICROBIN_NO_LISTING = mkDefault true;
> +      MICROBIN_PORT = mkDefault "8080";
> +    };
> +
> +    systemd.services.microbin = {
> +      after = [ "network-online.target" ];

Per https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/ :

> It is strongly recommended not to pull in [network-online.target] too liberally: for example network server software should generally not pull this in (since server software generally is happy to accept local connections even before any routable network interface is up), its primary purpose is network client software that cannot operate without network.

Consider `after = [ "network.target" ];` instead, unless this server's startup actually depends on Internet connectivity (which would be unlikely, esp. with telemetry switched off).

If this server must use `network-online.target`, please mention why in a comment.
