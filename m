From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Mon, 29 Nov 2021 13:23:16 +0000
Message-ID: <143134.rc758355917@nixpkgs.nixlore.dev>
In-Reply-To: <143134.rc757941345@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.rc757941345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r758355917
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kanidm.nix b/nixos/modules/services/databases/kanidm.nix
> @@ -0,0 +1,101 @@
> [...]
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          ExecPreStart = ''
> +            ${pkgs.kanidm}/bin/kanidmd domain_name_change \
> +              --config ${settingsFormat.generate "config.toml" cfg.settings} \
> +              -n ${cfg.ensureDomainName}
> +          '';

I’d like it if things get more declarative. Both of your ideas sound better than having a text file :)
