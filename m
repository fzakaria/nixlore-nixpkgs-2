From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add webdav-server-rs
Date: Tue, 23 Nov 2021 01:37:04 +0000
Message-ID: <146965.rc754751821@nixpkgs.nixlore.dev>
In-Reply-To: <146965.rc754371647@nixpkgs.nixlore.dev>
References: <146965@nixpkgs.nixlore.dev> <146965.rc754371647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146965#discussion_r754751821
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

Sorry I sort of confused myself here thinking the user referenced was the user accessing `webdav`, not the user that `webdav` is being ran as. My apologies, you are definitely correct.
