From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeswitch: 1.10.3 -> 1.10.5
Date: Sun, 20 Sep 2020 11:11:15 +0000
Message-ID: <96987.rc491680793@nixpkgs.nixlore.dev>
In-Reply-To: <96987.rc482762169@nixpkgs.nixlore.dev>
References: <96987@nixpkgs.nixlore.dev> <96987.rc482762169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96987#discussion_r491680793
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sofia-sip/default.nix b/pkgs/development/libraries/sofia-sip/default.nix
> @@ -1,19 +1,22 @@
> [...]
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];
>  
>    meta = with stdenv.lib; {
>      description = "Open-source SIP User-Agent library, compliant with the IETF RFC3261 specification";
> -    homepage = "http://sofia-sip.sourceforge.net/";
> +    homepage = "https://github.com/freeswitch/sofia-sip";
>      platforms = platforms.linux;

This does build on macos 10.14 _if_ you provide it with the `buildInput` `darwin.apple_sdk.frameworks.SystemConfiguration`
