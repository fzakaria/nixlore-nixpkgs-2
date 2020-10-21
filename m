From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuraft: init at 1.1.2
Date: Wed, 21 Oct 2020 11:48:14 +0000
Message-ID: <101247.rc509211467@nixpkgs.nixlore.dev>
In-Reply-To: <101247.patch.166eadee60ad@nixpkgs.nixlore.dev>
References: <101247@nixpkgs.nixlore.dev> <101247.patch.166eadee60ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101247#discussion_r509211467
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nuraft/default.nix b/pkgs/development/libraries/nuraft/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, fetchurl, cmake, boost172, asio, openssl, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nuraft";
> +  version = "1.1.2";
> +
> +  src = fetchurl {

Use fetchFromGitHub here:

```nix
  src = fetchFromGitHub {
    owner = "Ebay";
    repo = "NuRaft";
    rev = "${version}";
    sha256 = stdenv.lib.fakeSha256; /* Trust on first use to catch the true hash */
  };
```
