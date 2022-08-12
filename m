From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Fri, 12 Aug 2022 17:26:40 +0000
Message-ID: <185258.rc944669212@nixpkgs.nixlore.dev>
In-Reply-To: <185258.patch.f0cb8e00d6ae@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.patch.f0cb8e00d6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r944669212
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
> @@ -31,6 +32,11 @@ buildPythonPackage rec {
>      cd py
>    '';
>  
> +  postInstall = ''
> +    install -Dm 755 ../rb/lib/selenium/webdriver/atoms/getAttribute.js $out/${python.sitePackages}/selenium/webdriver/remote/getAttribute.js

Might be worth adding the ref to upstream issue (<https://github.com/SeleniumHQ/selenium/issues/9917>) as part of the changeset's comment so that we can easily check (using blame) when this workaround is no longer required.
