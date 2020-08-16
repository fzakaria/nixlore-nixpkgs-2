From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 16:48:50 +0000
Message-ID: <94610.rc471133740@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc471130961@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc471130961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r471133740
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -244,57 +356,156 @@ in
> [...]
> +      ];
> +    in (optional (cfg.extraConfig != "" || cfg.extraDatabaseConfig != "") ''
> +      The options `extraConfig` and `extraDatabaseConfig` of `services.openldap`
> +      are deprecated. This is due to the deprecation of `slapd.conf`
> +      upstream. Please migrate to `services.openldap.settings`.
> +
> +      You can run:
> +        slapcat -F ${configDir} -n0 -H 'ldap:///???(!(objectClass=olcSchemaConfig))'

Using this configuration: https://github.com/Mic92/dotfiles/blob/master/nixos/eve/modules/openldap/default.nix#L19

it also seems to not pick up yet my schema:

● openldap.service - LDAP server
     Loaded: loaded (/nix/store/a0vf2f37b63h1cziws81ml9f4m0v4cv2-unit-openldap.service/openldap.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Sun 2020-08-16 16:41:32 UTC; 6min ago
    Process: 6127 ExecStartPre=/nix/store/0fyrxmxa7ibkca2b4n3pjwfr536n3579-unit-script-openldap-pre-start/bin/openldap-pre-start (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 36ms

Aug 16 16:41:32 eve systemd[1]: Starting LDAP server...
Aug 16 16:41:32 eve openldap-pre-start[6184]: config file testing succeeded
Aug 16 16:41:32 eve slaptest[6184]: DIGEST-MD5 common mech free
Aug 16 16:41:32 eve openldap-pre-start[6306]: 5f3961bc olcObjectClasses: value #0 olcObjectClasses: ObjectClass not found: "uidObject"
Aug 16 16:41:32 eve openldap-pre-start[6306]: 5f3961bc config error processing cn=config: olcObjectClasses: ObjectClass not found: "uidObject"
Aug 16 16:41:32 eve openldap-pre-start[6306]: slaptest: bad configuration directory!
Aug 16 16:41:32 eve systemd[1]: openldap.service: Control process exited, code=exited, status=1/FAILURE
Aug 16 16:41:32 eve systemd[1]: openldap.service: Failed with result 'exit-code'.
Aug 16 16:41:32 eve systemd[1]: Failed to start LDAP server.
