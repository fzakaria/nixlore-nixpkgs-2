From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 28 Nov 2021 22:16:03 +0000
Message-ID: <143134.rc757958825@nixpkgs.nixlore.dev>
In-Reply-To: <143134.rc757941345@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.rc757941345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r757958825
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

I assumed naively, that it doesn't have a cost at all if the name isn't changed? At least thats what I'd expect from the implementation. I didn't find a way to fetch the current domain_name from the db. If there is one we could introduce a check.
