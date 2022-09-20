From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: Fix build error
Date: Tue, 20 Sep 2022 13:37:05 +0000
Message-ID: <192077.rc975375720@nixpkgs.nixlore.dev>
In-Reply-To: <192077.patch.58ba28355501@nixpkgs.nixlore.dev>
References: <192077@nixpkgs.nixlore.dev> <192077.patch.58ba28355501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192077#discussion_r975375720
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
> @@ -123,7 +123,12 @@ stdenv.mkDerivation rec {
> [...]
>    enableParallelBuilding = true;
>  
> -  NIX_CFLAGS_COMPILE = "-Wno-error";
> +  # Using c++14 because of build error
> +  # gsm_at.h:94:32: error: ISO C++17 does not allow dynamic exception specifications
> +  NIX_CFLAGS_COMPILE = [
> +    "-Wno-error"
> +    "-std=c++14"

This should probably go into `CXXFLAGS`, there are lots of `cc1: warning: command-line option '-std=c++14' is valid for C++/ObjC++ but not for C` messages when building.
