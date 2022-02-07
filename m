From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Mon, 07 Feb 2022 14:33:52 +0000
Message-ID: <143134.rc800715383@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r800715383
X-GitHub-Login: mweinelt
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

```suggestion
        ExecPreStart = ''
          # store the domain name if none exists
          if ! -e /var/lib/kanidm/.domain_name; then
            echo "${cfg.ensureDomainName}" > /var/lib/kanidm/.domain_name
          fi
          
          # migrate the domain name if it differs
          if ! cmp -s /var/lib/kandim/.domain_name <(echo "${cfg.ensureDomainName}"); then
            ${cfg.package}/bin/kanidmd domain_name_change \
              -c ${serverConfigFile} \
              -n ${cfg.ensureDomainName}
            echo "${cfg.ensureDomainName}" > /var/lib/kanidm/.domain_name
          fi
        '';
```
Something like this to resolve the initial discussion about the cost of unnecessary domain_name_changes?
