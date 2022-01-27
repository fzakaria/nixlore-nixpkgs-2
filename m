From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Thu, 27 Jan 2022 22:13:52 +0000
Message-ID: <157046.rc794041019@nixpkgs.nixlore.dev>
In-Reply-To: <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794041019
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,486 @@
> [...]
> +
> +      script = ''
> +        ${optionalString (cfg.database.passwordFile != null) ''
> +        HEADSCALE_DB_PASS="$(head -n1 ${cfg.database.passwordFile})"
> +        ''}
> +
> +        HEADSCALE_OIDC_CLIENT_SECRET="$(head -n1 ${cfg.openIdConnect.clientSecretFile})"
> +        ${cfg.package}/bin/headscale serve

```suggestion
        HEADSCALE_OIDC_CLIENT_SECRET="$(head -n1 ${escapeShellArg cfg.openIdConnect.clientSecretFile})"
        exec ${cfg.package}/bin/headscale serve
```
need the `exec` to not keep the shell that runs this script around forever
