From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: init at 1.30.1
Date: Tue, 11 Apr 2023 08:52:19 +0000
Message-ID: <223382.rc1162500709@nixpkgs.nixlore.dev>
In-Reply-To: <223382.patch.5d2cc163496d@nixpkgs.nixlore.dev>
References: <223382@nixpkgs.nixlore.dev> <223382.patch.5d2cc163496d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223382#discussion_r1162500709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -202,19 +81,11 @@ buildPythonPackage rec {
> [...]
> -    browsers-chromium = browsers-linux { withFirefox = false; };
> -    browsers-firefox = browsers-linux { withChromium = false; };
> -
> +  passthru = {
> +    driver = playwright-driver;
>      tests = {
> -      inherit driver browsers;
> +      driver = playwright-driver;

```suggestion
    inherit driver;
    tests = {
      inherit driver browsers;
```
