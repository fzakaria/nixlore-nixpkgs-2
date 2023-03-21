From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Tue, 21 Mar 2023 19:16:08 +0000
Message-ID: <214063.rc1143886374@nixpkgs.nixlore.dev>
In-Reply-To: <214063.rc1106486751@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.rc1106486751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1143886374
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

@AndersonTorres 
Hey sorry I didn't reply earlier. Even after reviewing github notification settings multiple times, I still seem to miss important ones.

I'm repackaging because the output that gets hosted needs the config file linked into $out/WEB_INF/config.php and it needs a symlink writable location linked into $out/WEB-INF/templates_c
I copied this behavior / workaround from [some other PHP webapp NixOS module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/cloudlog.nix#L44). Please tell me if this can be improved, happy to learn, thanks!
