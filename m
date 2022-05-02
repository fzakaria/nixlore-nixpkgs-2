From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Mon, 02 May 2022 23:25:26 +0000
Message-ID: <143134.rc863256023@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r863256023
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -0,0 +1,345 @@
> [...]
> +          assertion = !cfg.enablePam || options.services.kanidm.clientSettings.isDefined;
> +          message = ''
> +            <option>services.kanidm.clientSettings</option> needs to be configured
> +            for the PAM daemon to connect to the Kanidm server.
> +          '';
> +        }
> +        {
> +          assertion = !cfg.enableServer || (isNull cfg.serverSettings.domain

```suggestion
          assertion = !cfg.enableServer || (cfg.serverSettings.domain == null
```

https://nixos.org/manual/nix/stable/expressions/builtins.html#builtins-isNull
