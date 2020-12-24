From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Thu, 24 Dec 2020 14:19:19 +0000
Message-ID: <107505.rc548542709@nixpkgs.nixlore.dev>
In-Reply-To: <107505.patch.8533f37963ca@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.patch.8533f37963ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r548542709
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lotide.nix b/nixos/modules/services/web-apps/lotide.nix
> @@ -0,0 +1,104 @@
> [...]
> +          "HOST_URL_ACTIVITYPUB=${cfg.hostUrlActivityPub}"
> +          "HOST_URL_API=${cfg.hostUrlAPI}"
> +          "APUB_PROXY_REWRITES=${cfg.apubProxyRewrites}"
> +          "ALLOW_FORWARDED=${cfg.allowForwarded}"
> +          "SMTP_URL=${cfg.smtpUrl}"
> +          "SMTP_FROM=${cfg.smtpFrom}"
> +          "MEDIA_LOCATION=${cfg.mediaLocation}"
> +        ];

I prefer to use `systemd.services.<name>.environment` here instead, like so:
```
systemd.services.lotide = {
  environment = {
    DATABASE_URL = mkIf (cfg.databaseUrl != null) cfg.databaseUrl;
    HOST_URL_ACTIVITYPUB = cfg.hostUrlActivityPub;
    HOST_URL_API = cfg.hostUrlAPI;
    APUB_PROXY_REWRITES = cfg.apubProxyRewrites;
    ALLOW_FORWARDED = cfg.allowForwarded;
    SMTP_URL = cfg.smtpUrl;
    SMTP_FROM = cfg.smtpFrom;
    MEDIA_LOCATION = mkIf (cfg.mediaLocation != null) cfg.mediaLocation;
  };
};
```
