From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Enable '--with-termlib' & '--with-versioned-symbols'
Date: Tue, 15 Jun 2021 21:33:20 +0000
Message-ID: <126991.rc652168342@nixpkgs.nixlore.dev>
In-Reply-To: <126991.rc652138216@nixpkgs.nixlore.dev>
References: <126991@nixpkgs.nixlore.dev> <126991.rc652138216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126991#discussion_r652168342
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

Thanks for this; I'm pretty unfamiliar with ncurses packaging and I've been piecing things together today in an attempt to workaround some local tooling packaging.

I've dropped this, so at the moment it seems as if there's nothing useful in this PR at all; I'm inclined to close it since I can't figure out whether `--with-versioned-symbols` actually resolves my issue or not.

Is there anything else you would need to help get #95141 finalized?
