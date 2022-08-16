From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Tue, 16 Aug 2022 13:07:38 +0000
Message-ID: <161805.rc946755549@nixpkgs.nixlore.dev>
In-Reply-To: <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev> <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#discussion_r946755549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -0,0 +1,784 @@
> [...]
> +            then cfg.googleAnalyticsId
> +            else "";
> +          SENTRY_DSN = if cfg.sentryDsn != null
> +            then cfg.sentryDsn
> +            else "";
> +          TEAM_LOGO = if cfg.logo != null
> +            then cfg.logo
> +            else "";

```suggestion
          GOOGLE_ANALYTICS_ID = lib.optionalString (cfg.googleAnalyticsId != null) cfg.googleAnalyticsId
          SENTRY_DSN = lib.optionalStringf (cfg.sentryDsn != null) cfg.sentryDsn;
          TEAM_LOGO = lib.optionalString (cfg.logo != null) cfg.logo;
```
