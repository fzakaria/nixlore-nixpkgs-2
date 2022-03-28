From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec: init at ???
Date: Mon, 28 Mar 2022 10:14:45 +0000
Message-ID: <165954.rc836269469@nixpkgs.nixlore.dev>
In-Reply-To: <165954.rc836269192@nixpkgs.nixlore.dev>
References: <165954@nixpkgs.nixlore.dev> <165954.rc836269192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165954#discussion_r836269469
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/default.nix b/pkgs/applications/misc/parsec/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, fetchurl
> +}:
> +
> +let
> +  parsecDrvUsed = if parsecDrv != null then parsecDrv else stdenv.mkDerivation rec {
> +    name = "parsec-extracted";
> +    src = fetchurl {
> +      url = "https://builds.parsecgaming.com/package/parsec-linux.deb"; # Can't seem to find a link to a specific version, hopefully this wont change invalidating the derivation.

See also the fixed comment from AUR.
