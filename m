From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Tue, 01 Mar 2022 11:27:46 +0000
Message-ID: <158586.rc816684938@nixpkgs.nixlore.dev>
In-Reply-To: <158586.patch.0a1c8aef2531@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev> <158586.patch.0a1c8aef2531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#discussion_r816684938
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
> @@ -0,0 +1,488 @@
> [...]
> +                  };
> +                };
> +              })));
> +      default = {};
> +      example = literalExpression ''
> +        {
> +          ALLOWED_IFRAME_HOSTS = "https://example.com";
> +          WKHTMLTOPDF = "${pkgs.wkhtmltopdf}/bin/wkhtmltopdf";

I think this is why the manual test fails.
```suggestion
          WKHTMLTOPDF = "''${pkgs.wkhtmltopdf}/bin/wkhtmltopdf";
```
