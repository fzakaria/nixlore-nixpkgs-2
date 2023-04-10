From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: init at 1.30.1
Date: Mon, 10 Apr 2023 07:01:18 +0000
Message-ID: <223382.rc1161488972@nixpkgs.nixlore.dev>
In-Reply-To: <223382.patch.5d2cc163496d@nixpkgs.nixlore.dev>
References: <223382@nixpkgs.nixlore.dev> <223382.patch.5d2cc163496d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223382#discussion_r1161488972
X-GitHub-Login: yrd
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

We should probably add an assertion here to make sure that either Firefox or Chromium is included. Otherwise `playwright-browsers` could both everything and nothing.
