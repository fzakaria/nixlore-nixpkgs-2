From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxHash: Build with cmake and allow all platforms
Date: Sat, 04 Jun 2022 13:27:28 +0000
Message-ID: <163279.rc889533006@nixpkgs.nixlore.dev>
In-Reply-To: <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
References: <163279@nixpkgs.nixlore.dev> <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163279#discussion_r889533006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
> @@ -11,21 +17,26 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -i '/LIBXXH) $(DESTDIR/ d' Makefile
> -  '';
> +  patches = [
> +    # Merged in https://github.com/Cyan4973/xxHash/pull/649
> +    # Should be present in next release
> +    (fetchurl {
> +    name = "cmakeinstallfix.patch";
> +    url = "https://github.com/Cyan4973/xxHash/commit/636f966ecc713c84ddd3b7ccfde2bfb2cc7492a0.patch";

Line 24 to 26 are missing 2 spaces each.
