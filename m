From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Tue, 21 Mar 2023 19:22:17 +0000
Message-ID: <214063.rc1143892036@nixpkgs.nixlore.dev>
In-Reply-To: <214063.rc1106486751@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.rc1106486751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1143892036
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/anuko-time-tracker.nix b/nixos/modules/services/web-apps/anuko-time-tracker.nix
> @@ -0,0 +1,356 @@
> [...]
> +    define('RTL_CSS', 'rtl.css'); // For right to left languages.
> +    define('LANG_DEFAULT', '${cfg.settings.defaultLanguage}');
> +    define('CURRENCY_DEFAULT', '${cfg.settings.defaultCurrency}');
> +    define('EXPORT_DECIMAL_DURATION', ${lib.boolToString cfg.settings.exportDecimalDuration});
> +    define('REPORT_FOOTER', ${lib.boolToString cfg.settings.reportFooter});
> +    define('AUTH_MODULE', 'db');
> +  '';
> +  package = pkgs.stdenv.mkDerivation rec {

@AndersonTorres I had to refresh my memory but this is where I got the inspiration:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/cloudlog.nix#L44
