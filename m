From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Mon, 07 Feb 2022 14:47:28 +0000
Message-ID: <143134.rc800729317@nixpkgs.nixlore.dev>
In-Reply-To: <143134.rc800715383@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.rc800715383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r800729317
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -0,0 +1,335 @@
> [...]
> +        StateDirectory = "kanidm";
> +        StateDirectoryMode = "0700";
> +        ExecStart = "${cfg.package}/bin/kanidmd server -c ${serverConfigFile}";
> +        ExecPreStart = ''
> +          ${cfg.package}/bin/kanidmd domain_name_change \
> +            -c ${serverConfigFile} \
> +            -n ${cfg.ensureDomainName}
> +        '';

That has been resolved upstream, so `domain_name_change` is now cheap if it doesn’t actually change.
