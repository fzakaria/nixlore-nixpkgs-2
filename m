From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: init at 1.30.1
Date: Tue, 11 Apr 2023 08:55:20 +0000
Message-ID: <223382.rc1162504291@nixpkgs.nixlore.dev>
In-Reply-To: <223382.rc1161488972@nixpkgs.nixlore.dev>
References: <223382@nixpkgs.nixlore.dev> <223382.rc1161488972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223382#discussion_r1162504291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +  browsers-linux = { withFirefox ? true, withChromium ? true }: let
> +    fontconfig = makeFontsConf {
> +      fontDirectories = [];
> +    };
> +  in runCommand ("playwright-browsers"
> +    + lib.optionalString (withFirefox && !withChromium) "-firefox"
> +    + lib.optionalString (!withFirefox && withChromium) "-chromium")

```suggestion
  in runCommand ("playwright-browsers"
    + lib.optionalString withFirefox "-firefox"
    + lib.optionalString withChromium "-chromium")
```
plus the mentioned assertion from above
