From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Fri, 21 May 2021 13:33:11 +0000
Message-ID: <123828.rc636922512@nixpkgs.nixlore.dev>
In-Reply-To: <123828.rc636845323@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.rc636845323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r636922512
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  config = mkIf cfg.enable (lib.mkMerge [
> +    {
> +      systemd.services.solanum = {
> +        description = "Solanum IRC daemon";
> +        wantedBy = [ "network.target" ];
> +        environment = {
> +          BANDB_DBPATH = "/run/solanum/ban.db";

Actually nevermind, judging from the [systemd documentation](https://freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=) the location of the state dirs is not configurable.
