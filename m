From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Mon, 29 Nov 2021 13:07:04 +0000
Message-ID: <143134.rc758343502@nixpkgs.nixlore.dev>
In-Reply-To: <143134.rc757941345@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.rc757941345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r758343502
X-GitHub-Login: erictapen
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

Maybe we could ask upstream to implement either such a check or a possibilty to retrieve the domain name by querying the db? Adding a text file would work, but I'm somewhat hesitant to add it as a de-facto config file, considering that upstream explicitly doesn't want to have `domain_name` as config, but as a database entry:

https://github.com/kanidm/kanidm/issues/616
https://github.com/kanidm/kanidm/pull/617#issuecomment-978350062

Do you agree in principle that the `ensureDomainName` should be a thing?
