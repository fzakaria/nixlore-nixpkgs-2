From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rgxg: init at 0.1.2
Date: Sat, 03 Oct 2020 13:37:03 +0000
Message-ID: <99422.rc499148587@nixpkgs.nixlore.dev>
In-Reply-To: <99422.patch.90e603fcecf4@nixpkgs.nixlore.dev>
References: <99422@nixpkgs.nixlore.dev> <99422.patch.90e603fcecf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99422#discussion_r499148587
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rgxg/default.nix b/pkgs/tools/text/rgxg/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rgxg";
> +  version = "0.1.2";
> +
> +  src = fetchurl {

`fetchurl` is not the best option here, because github generates those files on-the-fly containing timestamps that unpredictably change the hash sum. Use fetchFromGitHub:

```nix
src = fetchFromGitHub {
   owner = "rgxg"
   repo = "rgxg";
   rev = "v${version}";
   hash = stdenv.lib.fakeSri; # nix will fail the hash check, but will return the true checksum; update accordingly
};
```
