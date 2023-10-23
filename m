From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 20:25:50 +0000
Message-ID: <231065.rc1369229920@nixpkgs.nixlore.dev>
In-Reply-To: <231065.patch.bf5f01ee527f@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.patch.bf5f01ee527f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369229920
X-GitHub-Login: Janik-Haag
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

The content was converted to json before iirc but `settingsFormat` is set to `pkgs.formats.yaml` wouldn't this break because of this? As far as I'm aware json is a subset of yaml but not the other way around.
