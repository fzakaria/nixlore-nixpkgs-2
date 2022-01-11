From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bookstack: Improve configuration handling and fix issues
Date: Tue, 11 Jan 2022 15:01:46 +0000
Message-ID: <154564.rc782232248@nixpkgs.nixlore.dev>
In-Reply-To: <154564.patch.07b64a2ad725@nixpkgs.nixlore.dev>
References: <154564@nixpkgs.nixlore.dev> <154564.patch.07b64a2ad725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154564#discussion_r782232248
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -290,50 +357,47 @@ in {
> [...]
> +                else if false == v then "false"
> +                else if isSecret v then v._secret
> +                else throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty {}) v}";
> +            };
> +          };
> +          secretPaths = lib.mapAttrsToList (_: v: v._secret) (lib.filterAttrs (_: isSecret) cfg.config);
> +          mkSecretReplacement = file: ''
> +            replace-secret '${file}' '${file}' "${cfg.dataDir}/.env"

```suggestion
            replace-secret ${escapeShellArgs [ file file "${cfg.dataDir}/.env" ]}
```
could the setup unit be replaced by a preStart script on the main unit and the systemd credentials mechanism for secrets? (see "Credentials" in the systemd.exce manpage for reference)
