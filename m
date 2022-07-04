From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python310Packages.google-auth: remove pyopenssl
Date: Mon, 04 Jul 2022 09:35:43 +0000
Message-ID: <180082.rc912817934@nixpkgs.nixlore.dev>
In-Reply-To: <180082.r1027285555@nixpkgs.nixlore.dev>
References: <180082@nixpkgs.nixlore.dev> <180082.r1027285555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180082#discussion_r912817934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
> @@ -29,8 +29,12 @@ buildPythonPackage rec {
>      cachetools
>      pyasn1-modules
>      rsa
> -    pyopenssl
>      pyu2f
> +  ] ++ lib.optionals (!(stdenv.isDarwin && stdenv.isAarch64)) [

Please stop doing dependencies platform specific if they really aren't. Either we drop this for all platforms or aarch64-darwin is out of luck. I can't test this when updating on linux and when the dependency changes in the future it will break silenetly.
