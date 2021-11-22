From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add webdav-server-rs
Date: Mon, 22 Nov 2021 15:12:42 +0000
Message-ID: <146965.rc754371647@nixpkgs.nixlore.dev>
In-Reply-To: <146965.patch.ce4ad53e6a98@nixpkgs.nixlore.dev>
References: <146965@nixpkgs.nixlore.dev> <146965.patch.ce4ad53e6a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146965#discussion_r754371647
X-GitHub-Login: aanderse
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

You might want to make this conditional on whether `cfg.user == "webdav"` and `cfg.group == "webdav"`. What if the user specified isn't declared in `configuration.nix`?
