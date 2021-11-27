From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nifi: init at 1.16.0
Date: Sat, 27 Nov 2021 17:21:07 +0000
Message-ID: <143878.rc757801979@nixpkgs.nixlore.dev>
In-Reply-To: <143878.rc745362451@nixpkgs.nixlore.dev>
References: <143878@nixpkgs.nixlore.dev> <143878.rc745362451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143878#discussion_r757801979
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nifi.nix b/nixos/modules/services/web-apps/nifi.nix
> @@ -0,0 +1,252 @@
> [...]
> +          test -f '/var/lib/nifi/conf/stateless.properties'                 || (cp '${cfg.package}/share/nifi/conf/stateless.properties' '/var/lib/nifi/conf' && chmod 0640 '/var/lib/nifi/conf/stateless.properties')
> +          test -f '/var/lib/nifi/conf/state-management.xml'                 || (cp '${cfg.package}/share/nifi/conf/state-management.xml' '/var/lib/nifi/conf' && chmod 0640 '/var/lib/nifi/conf/state-management.xml')
> +          test -f '/var/lib/nifi/conf/zookeeper.properties'                 || (cp '${cfg.package}/share/nifi/conf/zookeeper.properties' '/var/lib/nifi/conf' && chmod 0640 '/var/lib/nifi/conf/zookeeper.properties')
> +          ${optionalString ((cfg.initUser!=null) && (cfg.initPasswordFile!=null)) ''
> +            awk -F'[<|>]' '/property name="Username"/ {if ($3!="") f=1} END{exit !f}' /var/lib/nifi/conf/login-identity-providers.xml || ${cfg.package}/bin/nifi.sh set-single-user-credentials ${cfg.initUser} $(cat ${cfg.initPasswordFile})
> +          ''}
> +          ${optionalString (cfg.enableHTTPS == false) ''
> +            awk -F'=' '/^nifi.remote.input.secure=/ {if ($2=="false") f=1} END{exit !f}' /var/lib/nifi/conf/nifi.properties                   || sed -i -e 's|nifi.remote.input.secure=.*|nifi.remote.input.secure=false|g' /var/lib/nifi/conf/nifi.properties

Allowed this variant?:
```
...
          ${optionalString ((cfg.initUser!=null) && (cfg.initPasswordFile!=null)) ''
            ${cfg.package}/bin/nifi.sh set-single-user-credentials ${cfg.initUser} $(cat ${cfg.initPasswordFile})
          ''}
          ${optionalString (cfg.enableHTTPS == false) ''
            sed -i -e 's|nifi.remote.input.secure=.*|nifi.remote.input.secure=false|g' /var/lib/nifi/conf/nifi.properties
            sed -i -e 's|nifi.web.http.host=.*|nifi.web.http.host=${cfg.listenHost}|g' /var/lib/nifi/conf/nifi.properties
            sed -i -e 's|nifi.web.http.port=.*|nifi.web.http.port=${(toString cfg.listenPort)}|g' /var/lib/nifi/conf/nifi.properties
...
```
