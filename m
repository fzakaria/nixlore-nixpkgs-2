From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Enable '--with-termlib' & '--with-versioned-symbols'
Date: Tue, 15 Jun 2021 20:46:02 +0000
Message-ID: <126991.rc652138216@nixpkgs.nixlore.dev>
In-Reply-To: <126991.patch.4177b2d3e9a0@nixpkgs.nixlore.dev>
References: <126991@nixpkgs.nixlore.dev> <126991.patch.4177b2d3e9a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126991#discussion_r652138216
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -12,6 +14,12 @@
>  , buildPackages
>  }:
>  
> +let
> +  soname_tinfo = if onlytinfo
> +    then "tinfo"
> +    else "tinfow";

I'm kinda blindly copying this idiom from the OpenSUSE packaging docs, but it seems like the only "sane" way to handle this situation where something else might also be providing `libtinfo` (unless I'm misunderstanding something here).
