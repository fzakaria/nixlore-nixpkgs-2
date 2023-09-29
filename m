From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Fri, 29 Sep 2023 02:30:37 +0000
Message-ID: <245184.rc1340835629@nixpkgs.nixlore.dev>
In-Reply-To: <245184.patch.41cd030665cf@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.patch.41cd030665cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1340835629
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,113 @@
> [...]
> +    };
> +
> +    systemd.services.audiobookshelf = {
> +      description = "Audiobookshelf is a self-hosted audiobook and podcast server";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];

Per https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/ :

> It is strongly recommended not to pull in [network-online.target] too liberally: for example network server software should generally not pull this in (since server software generally is happy to accept local connections even before any routable network interface is up), its primary purpose is network client software that cannot operate without network.

Consider `after = [ "network.target" ];` instead, unless this server's startup actually depends on Internet connectivity.

If this server must use `network-online.target`, please mention why in a comment.
