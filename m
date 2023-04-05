From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Wed, 05 Apr 2023 20:21:34 +0000
Message-ID: <214063.rc1158972487@nixpkgs.nixlore.dev>
In-Reply-To: <214063.patch.7532dbaa32f6@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.patch.7532dbaa32f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1158972487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/anuko-time-tracker.nix b/nixos/modules/services/web-apps/anuko-time-tracker.nix
> @@ -0,0 +1,356 @@
> [...]
> +    define('EXPORT_DECIMAL_DURATION', ${lib.boolToString cfg.settings.exportDecimalDuration});
> +    define('REPORT_FOOTER', ${lib.boolToString cfg.settings.reportFooter});
> +    define('AUTH_MODULE', 'db');
> +  '';
> +  package = pkgs.stdenv.mkDerivation rec {
> +    pname = "anuko-time-tracker";
> +    version = src.version;
> +    src = pkgs.anuko-time-tracker;

```suggestion
    src = pkgs.anuko-time-tracker;
    nativeBuildInputs = [ xorg.lndir ];
```
