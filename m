From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-geoip: init at 202112090029
Date: Wed, 01 Dec 2021 23:50:16 +0000
Message-ID: <147010.rc760659164@nixpkgs.nixlore.dev>
In-Reply-To: <147010.patch.7747c1559309@nixpkgs.nixlore.dev>
References: <147010@nixpkgs.nixlore.dev> <147010.patch.7747c1559309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147010#discussion_r760659164
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/v2ray-geoip/default.nix b/pkgs/data/misc/v2ray-geoip/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

Could be simpler:
```
let
  version = "202111250029";
in
fetchurl {
  name = "v2ray-geoip-${version}";
  url = "https://github.com/v2fly/geoip/releases/download/${version}/geoip.dat";
  sha256 = ...

  downloadToTemp = true;
  recursiveHash = true;

  postFetch = "install -Dm0644 $downloadedFile $out/share/v2ray/geoip.dat";
  meta = ...
}
```
