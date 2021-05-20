From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Thu, 20 May 2021 23:35:26 +0000
Message-ID: <123828.rc636541130@nixpkgs.nixlore.dev>
In-Reply-To: <123828.patch.48c16e48aaaa@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.patch.48c16e48aaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r636541130
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +      systemd.tmpfiles.rules = [
> +        "d ${cfg.statedir} - ${cfg.user} ${cfg.group} - -"
> +      ];
> +
> +      systemd.services.solanum = {
> +        description = "Solanum IRC daemon";
> +        wantedBy = [ "multi-user.target" ];

`after = [ "network.target" ];` seems like a good shout as well.
