From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Thu, 12 May 2022 20:49:49 +0000
Message-ID: <172749.rc871798118@nixpkgs.nixlore.dev>
In-Reply-To: <172749@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#discussion_r871798118
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10251,7 +10251,7 @@ with pkgs;
>    silc_server = callPackage ../servers/silc-server { };
>  
>    sile = callPackage ../tools/typesetting/sile {
> -    lua = lua5_4;
> +    lua = lua5_3;

Hmm, there should be a different fix. SILE only requires `compat53` on Lua 5.2 or older. It doesn't need it on 5.3 or above — nor does anything for that matter. That should be fixed in Nix packaging somewhere (note it is kind of silly that setting this to 5.3 works since the library in question is a ship for *less than* 5.3 to shim features.
