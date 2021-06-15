From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Enable '--with-termlib' & '--with-versioned-symbols'
Date: Tue, 15 Jun 2021 21:18:30 +0000
Message-ID: <126991.rc652159949@nixpkgs.nixlore.dev>
In-Reply-To: <126991.rc652138216@nixpkgs.nixlore.dev>
References: <126991@nixpkgs.nixlore.dev> <126991.rc652138216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126991#discussion_r652159949
X-GitHub-Login: andersk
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

Surely you meant to check for `unicode`? That’s the difference between `libncurses` and `libncursesw`.

But, `libtinfo` and `libtinfow` are supposed to be compatible, so that a separate `libtinfow` is not necessary. There have been bugs with this in the past, but they were treated as bugs by the upstream maintainer and fixed (https://bugzilla.redhat.com/show_bug.cgi?id=1580323).
