From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: init
Date: Sun, 08 Aug 2021 14:06:04 +0000
Message-ID: <131545.rc684780453@nixpkgs.nixlore.dev>
In-Reply-To: <131545.patch.5c2478ba3cc2@nixpkgs.nixlore.dev>
References: <131545@nixpkgs.nixlore.dev> <131545.patch.5c2478ba3cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131545#discussion_r684780453
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -0,0 +1,52 @@
> [...]
> +        defaultText = "pkgs.influxdb2";
> +        description = "influxdb2 derivation to use";
> +        type = types.package;
> +      };
> +      settings = mkOption {
> +        default = { };
> +        description = "configuration options for influxdb2";
> +        type = types.attrs;

```suggestion
        type = (pkgs.formats.json {}).type;
```
