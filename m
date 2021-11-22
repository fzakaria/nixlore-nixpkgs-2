From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add webdav-server-rs
Date: Mon, 22 Nov 2021 15:17:58 +0000
Message-ID: <146965.rc754376781@nixpkgs.nixlore.dev>
In-Reply-To: <146965.patch.ce4ad53e6a98@nixpkgs.nixlore.dev>
References: <146965@nixpkgs.nixlore.dev> <146965.patch.ce4ad53e6a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146965#discussion_r754376781
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/webdav-server-rs.nix b/nixos/modules/services/network-filesystems/webdav-server-rs.nix
> @@ -0,0 +1,109 @@
> [...]
> +      webdav.gid = config.ids.gids.webdav;
> +    };
> +
> +    systemd.services.webdav-server-rs = {
> +      description = "WebDAV server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {

Can we possibly add [CapabilityBoundingSet](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#CapabilityBoundingSet=), and maybe a few other [`Protect*` values](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#ProtectHostname=)?

You get bonus points if you do that. You get even more bonus points if you create a PR upstream adding these values.
