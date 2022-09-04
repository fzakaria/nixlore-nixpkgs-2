From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Sun, 04 Sep 2022 16:28:09 +0000
Message-ID: <185258.rc962339508@nixpkgs.nixlore.dev>
In-Reply-To: <185258.rc944669212@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.rc944669212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962339508
X-GitHub-Login: SuperSandro2000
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

> Might be worth adding the ref to upstream issue ([SeleniumHQ/selenium#9917](https://github.com/SeleniumHQ/selenium/issues/9917)) as part of the changeset's comment so that we can easily check (using blame) when this workaround is no longer required.

The real problem is that we can't easily run their bazel build infrastructure and I fail to understand what needs to be run to only install those files. 

> as part of the changeset's comment

I am not sure what you mean by that. You want to add it to this commit?
