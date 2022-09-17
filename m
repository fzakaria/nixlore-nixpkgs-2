From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycurl: Fix build on `aarch64-darwin`
Date: Sat, 17 Sep 2022 20:42:48 +0000
Message-ID: <191545.rc973626720@nixpkgs.nixlore.dev>
In-Reply-To: <191545.rc973441626@nixpkgs.nixlore.dev>
References: <191545@nixpkgs.nixlore.dev> <191545.rc973441626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191545#discussion_r973626720
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
> @@ -72,6 +73,9 @@ buildPythonPackage rec {
>      "test_libcurl_ssl_gnutls"
>      # AssertionError: assert 'crypto' in ['curl']
>      "test_ssl_in_static_libs"
> +  ] ++ lib.optionals (stdenv.isDarwin || stdenv.isAarch64) [

Good catch, that should totally be a `&&`, fixing now.

I agree it's a bad sign. I don't know how to fix it though, and at minimum this seems like a reasonable stopgap.
