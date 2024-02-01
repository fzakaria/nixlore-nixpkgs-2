From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Thu, 01 Feb 2024 14:51:07 +0000
Message-ID: <247118.rc1474607155@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1474607155
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,529 @@
> [...]
> +              (name: path: "export ${name}=$(cat ${path})")
> +              (filterAttrs (_: p: p != null) cfg.secretFiles)))}
> +
> +          envsubst '$TURN_PASSWORD $TURN_SECRET $STUN_PASSWORD $AUTH_CLIENT_SECRET $IDP_MGMT_CLIENT_SECRET' < ${stateDir}/management.json.copy > ${stateDir}/management.json
> +
> +          rm -rf ${stateDir}/web-ui
> +          mkdir -p ${stateDir}/web-ui
> +          cp -R ${pkgs.netbird-dashboard}/* ${stateDir}/web-ui

```suggestion
          cp -R ${cfg.dashboard}/* ${stateDir}/web-ui
```
