From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmtp: 1.1.18 -> 1.1.19
Date: Wed, 03 Nov 2021 12:24:30 +0000
Message-ID: <144290.rc741884773@nixpkgs.nixlore.dev>
In-Reply-To: <144290.patch.0d1e63dd1d06@nixpkgs.nixlore.dev>
References: <144290@nixpkgs.nixlore.dev> <144290.patch.0d1e63dd1d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144290#discussion_r741884773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmtp/default.nix b/pkgs/development/libraries/libmtp/default.nix
> @@ -24,30 +31,26 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ libiconv ];
>  
> -  propagatedBuildInputs = [
> -    libusb1
> -  ];
> +  propagatedBuildInputs = [ libusb1 ];
> +
> +  preConfigure = "./autogen.sh";

This should be a multiline string. Also maybe it can be replaced with autoreconfHook.
