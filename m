From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Fri, 21 May 2021 12:13:27 +0000
Message-ID: <123828.rc636869905@nixpkgs.nixlore.dev>
In-Reply-To: <123828.rc636845323@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.rc636845323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r636869905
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

It probably depends on some systemd configuration we should reference where the state dir ends up?
