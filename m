From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add webdav-server-rs
Date: Tue, 23 Nov 2021 06:17:55 +0000
Message-ID: <146965.rc754826702@nixpkgs.nixlore.dev>
In-Reply-To: <146965.rc754376781@nixpkgs.nixlore.dev>
References: <146965@nixpkgs.nixlore.dev> <146965.rc754376781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146965#discussion_r754826702
X-GitHub-Login: pmeiyu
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

I have restricted CapabilityBoundingSet to `[ "CAP_SETUID" "CAP_SETGID" ]` and added some **Private***, **Protect*** restrictions.  However I am not a security expert, more suggestions are welcome.
