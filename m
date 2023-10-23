From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 20:29:43 +0000
Message-ID: <231065.rc1369233442@nixpkgs.nixlore.dev>
In-Reply-To: <231065.rc1369229920@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.rc1369229920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369233442
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -0,0 +1,211 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +    };
> +
> +    traffic_db.settings = mkOption {
> +      type = settingsFormat.type;
> +      description = "Additional settings for /etc/fastnetmon/traffic_db.conf";
> +    };

`(pkgs.formats.yaml {}).type` is the same as `(pkgs.formats.json {}).type`, since they share the same data model.
The real difference is the `.generate` function, which will produce nicely formatted json or yaml, but we don't use it for either
