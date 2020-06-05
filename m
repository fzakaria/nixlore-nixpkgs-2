From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: Add support for mod_opusfile
Date: Fri, 05 Jun 2020 18:53:27 +0000
Message-ID: <89556.rc436106308@nixpkgs.nixlore.dev>
In-Reply-To: <89556.rc436102627@nixpkgs.nixlore.dev>
References: <89556@nixpkgs.nixlore.dev> <89556.rc436102627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89556#discussion_r436106308
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
> @@ -114,7 +112,8 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  NIX_CFLAGS_COMPILE = "-Wno-error";
> +  NIX_CFLAGS_COMPILE = "-Wno-error"
> +    + lib.optionalString (lib.elem libopus buildInputs) " -I${lib.getDev libopus}/include/opus";

It's when building with the opusfile module. opusfile uses `libopusenc` which wants to use `libopus` by `#include <opus.h>`. However, the nixpkgs libopus has the header in the `opus` subdirectory.
