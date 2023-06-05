From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/librenms: init at 23.9.1
Date: Mon, 05 Jun 2023 15:08:46 +0000
Message-ID: <233991.rc1218214065@nixpkgs.nixlore.dev>
In-Reply-To: <233991.patch.fb4ea32e60ef@nixpkgs.nixlore.dev>
References: <233991@nixpkgs.nixlore.dev> <233991.patch.fb4ea32e60ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233991#discussion_r1218214065
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -0,0 +1,670 @@
> [...]
> +    $config['rrdtool'] = "${pkgs.rrdtool}/bin/rrdtool";
> +    $config['snmpwalk'] = "${pkgs.net-snmp}/bin/snmpwalk";
> +    $config['snmpget'] = "${pkgs.net-snmp}/bin/snmpget";
> +    $config['snmpgetnext'] = "${pkgs.net-snmp}/bin/snmpgetnext";
> +    $config['snmpbulkwalk'] = "${pkgs.net-snmp}/bin/snmpbulkwalk";
> +
> +    ${optionalString (cfg.config.extraConfig != null) cfg.config.extraConfig}
> +  '' + optionalString (cfg.config.authMechanism == "ldap") ''

Maybe an LDAP settings object would be nicer, probably requires less maintenance and less code.
