From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 28 Nov 2021 19:39:27 +0000
Message-ID: <143134.rc757941345@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r757941345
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

This seems to be a pretty expensive operation and according to the kanidm docs
> WARNING: This WILL break ALL u2f/webauthn tokens that have been enrolled, which MAY cause accounts to be locked out and unrecoverable until further action is taken. DO NOT CHANGE the domain_name unless REQUIRED and have a plan on how to manage these issues.

So, I think if we add support to change the domain name in nix, we only want to run this if the domain is different.
