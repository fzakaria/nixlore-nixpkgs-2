From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add webdav-server-rs
Date: Tue, 23 Nov 2021 06:32:47 +0000
Message-ID: <146965.rc754831604@nixpkgs.nixlore.dev>
In-Reply-To: <146965.rc754371647@nixpkgs.nixlore.dev>
References: <146965@nixpkgs.nixlore.dev> <146965.rc754371647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146965#discussion_r754831604
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/webdav-server-rs.nix b/nixos/modules/services/network-filesystems/webdav-server-rs.nix
> @@ -0,0 +1,109 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.webdav-server-rs;
> +  format = pkgs.formats.toml { };
> +  settings = recursiveUpdate
> +    {
> +      server.uid = config.users.users."${cfg.user}".uid;
> +      server.gid = config.users.groups."${cfg.group}".gid;

I have added two assertions to ensure uid and gid are defined.
