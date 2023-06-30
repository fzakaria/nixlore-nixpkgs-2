From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Fri, 30 Jun 2023 12:11:23 +0000
Message-ID: <228288.rc1247793477@nixpkgs.nixlore.dev>
In-Reply-To: <228288.rc1205920324@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.rc1205920324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1247793477
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mqtt2influxdb.nix b/nixos/modules/services/misc/mqtt2influxdb.nix
> @@ -0,0 +1,248 @@
> [...]
> +          type = with types; nullOr str;
> +          default = null;
> +          description = mdDoc ''
> +            MQTT password.
> +
> +            It is highly suggested to use here replacement through
> +            environmentFiles as otherwise the password is put world readable to
> +            the store.

Oh I see what you mean by `passwordFile` now. Is that some new standard approach? I like much more that I can hide any field in configuration file when `environmentFiles` are used instead of just having that option only for specific options. At the same time I won't argue if you say that it is a new approach to get rid of `password` options everywhere in NixOS.
