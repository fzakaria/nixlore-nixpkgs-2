From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playwright: 1.27.1 -> 1.31.1
Date: Tue, 11 Apr 2023 08:50:32 +0000
Message-ID: <214939.rc1162498345@nixpkgs.nixlore.dev>
In-Reply-To: <214939.patch.13a464432548@nixpkgs.nixlore.dev>
References: <214939@nixpkgs.nixlore.dev> <214939.patch.13a464432548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214939#discussion_r1162498345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -79,43 +74,18 @@ let
> [...]
> +  browsers-linux = {}: let
>      fontconfig = makeFontsConf {
>        fontDirectories = [];
>      };
> -  in runCommand ("playwright-browsers"
> -    + lib.optionalString (withFirefox && !withChromium) "-firefox"
> -    + lib.optionalString (!withFirefox && withChromium) "-chromium")
> +  in runCommand ("playwright-browsers")

```suggestion
  in runCommand "playwright-browsers"
```
