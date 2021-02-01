From: "marzipankaiser" <marzipankaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: fix type error for haskellPackages
Date: Mon, 01 Feb 2021 11:39:04 +0000
Message-ID: <111534.c770793279@nixpkgs.nixlore.dev>
In-Reply-To: <111534@nixpkgs.nixlore.dev>
References: <111534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111534#issuecomment-770793279
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually this type works (tested locally):
> 
> ```nix
> with types; attrsOf
>     (either package
>         (functionTo package))
> ```
> 
> We should probably watch ofborg eval time (or something like that) on this pr though, as haskellPackages is quite huge..
> 
> And an alias for this type should probably be added somewhere in `lib`...

Using this type, my system evaluates successfully on master+this change (build still running, but should not be affected by types AFAIK).

[Edit Sry, I overread that you already tested it]
