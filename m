From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 05 Apr 2023 22:33:42 +0000
Message-ID: <224881.rc1159089090@nixpkgs.nixlore.dev>
In-Reply-To: <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1159089090
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,330 @@
> [...]
> +        else if boolSetting "bind-interfaces" then "bind"
> +        else "all";
> +      DNSSEC = boolSetting "dnssec";
> +      DNS_BOGUS_PRIV = boolSetting "bogus-priv";
> +      DNS_FQDN_REQUIRED = boolSetting "domain-needed";
> +      QUERY_LOGGING = boolSetting "log-queries";
> +      TEMPERATUREUNIT = uiConfig.temperatureUnit;
> +      WEBTHEME = uiConfig.theme;

These two settings come from the pihole-admin module. It's a bit dodgy that this single config file is shared between the two.

I think patching pihole-admin to use a separate config file will be difficult, since it accesses both its own and pihole-ftl's settings here.
