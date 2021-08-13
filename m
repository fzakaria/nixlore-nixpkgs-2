From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.13.1
Date: Fri, 13 Aug 2021 07:46:37 +0000
Message-ID: <133672.rc688313942@nixpkgs.nixlore.dev>
In-Reply-To: <133672.rc688088352@nixpkgs.nixlore.dev>
References: <133672@nixpkgs.nixlore.dev> <133672.rc688088352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133672#discussion_r688313942
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/default.nix b/pkgs/development/web/playwright/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  version = "1.13.1";
> +  pname = "playwright";
> +
> +  src = fetchurl {
> +    url = "https://playwright.azureedge.net/builds/chromium/${chromium-rev}/chromium-linux.zip";

It is. The main issue to create a playwright package is that playwright compiles the 3 browsers (chromium, firefox and webkit) with some patches. My idea here is to get the generated binaries and do what we are doing for google-chrome and firefox-bin. Ideally, I'd like to reuse what we are doing on those packages, that's why this derivation depends on google-chrome at build time
