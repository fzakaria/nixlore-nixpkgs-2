From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Sun, 02 Apr 2023 21:51:33 +0000
Message-ID: <218545.rc1155380284@nixpkgs.nixlore.dev>
In-Reply-To: <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1155380284
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,369 @@
> [...]
> +        !(clientCfg.localToRemote == [] && clientCfg.dynamicToRemote == null))
> +        (attrValues cfg.clients);
> +      message = ''
> +        Either one of services.wstunnel.clients.<name>.localToRemote or services.wstunnel.clients.<name>.dynamicToRemote must be set.
> +      '';
> +    }
> +    ];
> +  };

these should be split into one assertion for each thing instead of using `all` and give the key of the client or server that failed the assertion. otherwise it can be really hard to find errors, and nix is already sufficiently incomprehensible for people :/
