From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 6.4.5 -> 7.5.2
Date: Thu, 17 Jun 2021 04:55:02 +0000
Message-ID: <126996.rc653224324@nixpkgs.nixlore.dev>
In-Reply-To: <126996.rc653110225@nixpkgs.nixlore.dev>
References: <126996@nixpkgs.nixlore.dev> <126996.rc653110225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126996#discussion_r653224324
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpqxx/default.nix b/pkgs/development/libraries/libpqxx/default.nix
> @@ -1,24 +1,24 @@
> [...]
>  
> -  nativeBuildInputs = [ gnused python2 ];
> -  buildInputs = [ postgresql doxygen xmlto ];
> +  nativeBuildInputs = [ gnused python3 ];
> +  buildInputs = [ postgresql ];
>  
>    preConfigure = ''
>      patchShebangs .

it looks like only `./tools/splitconfig` needs to be patched for it to work but is it necessary to also patch the scripts that use `/bin/sh`?
