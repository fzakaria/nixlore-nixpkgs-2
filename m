From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: fix firefox
Date: Fri, 17 Feb 2023 13:00:57 +0000
Message-ID: <197899.rc1109776316@nixpkgs.nixlore.dev>
In-Reply-To: <197899.patch.7a2a84f74a48@nixpkgs.nixlore.dev>
References: <197899@nixpkgs.nixlore.dev> <197899.patch.7a2a84f74a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197899#discussion_r1109776316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -79,6 +83,22 @@ let
> [...]
> +    browser_revs =
> +    let
> +      file = fetchurl {
> +        url =
> +          "https://raw.githubusercontent.com/microsoft/playwright/v${driverVersion}/packages/playwright-core/browsers.json";
> +        sha256 = "11a1n65l43nfyjn0qrsjjyjl7psvqa67k4kiv8x624faga4zl3mk";
> +      };
> +      raw_data = fromJSON (readFile file);

```suggestion
      raw_data = lib.importJSON file;
```
