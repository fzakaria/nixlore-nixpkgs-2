From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Sat, 15 Apr 2023 12:36:38 +0000
Message-ID: <225274.rc1167489582@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161951357@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161951357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1167489582
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,401 @@
> [...]
> +      path = cfg.extraPackages;
> +      environment = cfg.environment // compatEnv // options;
> +
> +      script = ''
> +        ${lib.concatLines (lib.mapAttrsToList (name: _: ''
> +          read -r ${name} <"$CREDENTIALS_DIRECTORY"/${name}
> +          export ${name}
> +        '') secrets)}

Ah, thanks, I think I understand you point now. Basically https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1161173589, except that I kept a few potentially useful options.

If I understand correctly, new NixOS modules should prefer documentation over configuration, so we should avoid defining options. In this case, remove `auth` block and document that client secret can be set via an environment variable in a file (since PufferPanel lacks a good documentation page for configuration, I think an explicit example is of great value).

I think we can also remove all other options except `enable`, `package`, `extraPackages`, `extraGroups`, `environment` and `environmentFile` since everything can be set via environment variables. As you’ve said in https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1161958273, it’s likely that the user would want to run PufferPanel behind reverse proxy with TLS (e.g. nginx or caddy), so we don’t lose much from removing `openFirewall` option. What do you think?
