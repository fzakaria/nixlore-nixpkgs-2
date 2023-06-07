From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-tools: init at 12.1.2
Date: Wed, 07 Jun 2023 05:20:19 +0000
Message-ID: <231229.rc1220862372@nixpkgs.nixlore.dev>
In-Reply-To: <231229.rc1220857196@nixpkgs.nixlore.dev>
References: <231229@nixpkgs.nixlore.dev> <231229.rc1220857196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231229#discussion_r1220862372
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchurl, fetchPypi, buildPythonPackage, typing-extensions }:
> +let
> +  version = "16.0.19";
> +  devkit = fetchurl {
> +    url = "https://github.com/frida/frida/releases/download/${version}/frida-core-devkit-${version}-linux-x86_64.tar.xz";

It would be very difficult. The frida devkit build process is extremely complex and would require a lot of work to do in a derivation. I can try to do this, but would prefer to merge like this as a first stage.
