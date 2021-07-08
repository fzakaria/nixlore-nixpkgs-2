From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmalert: init
Date: Thu, 08 Jul 2021 01:57:36 +0000
Message-ID: <129526.rc665815777@nixpkgs.nixlore.dev>
In-Reply-To: <129526.patch.50e6d19ae781@nixpkgs.nixlore.dev>
References: <129526@nixpkgs.nixlore.dev> <129526.patch.50e6d19ae781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129526#discussion_r665815777
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vmalert.nix b/nixos/modules/services/monitoring/vmalert.nix
> @@ -0,0 +1,124 @@
> [...]
> +      default = "http://localhost:8428";
> +      description = ''
> +        PromQL compatible datasource
> +      '';
> +    };
> +
> +    configuration = mkOption {
> +      type = types.nullOr types.attrs;

```suggestion
      type = (pkgs.formats.yaml {}).format;
```

maybe?
