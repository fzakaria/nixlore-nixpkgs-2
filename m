From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt-unicode 9.31 gives prompt in the middle of the screen
Date: Wed, 05 Jul 2023 11:16:35 +0000
Message-ID: <241646.c1621550329@nixpkgs.nixlore.dev>
In-Reply-To: <241646@nixpkgs.nixlore.dev>
References: <241646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241646#issuecomment-1621550329
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rewrapMode: never` doesn't seem to change anything for me.
However `geometry: 80x240+0+0` did ~work.

That being said even after that scrolling is still very broken (you get a massive scroll history on startup). I tried alacrity as a less broken and more maintained alternative but it doesn't have a scrollbar. I ended up just downgrading urxvt:

```nix
  package = (pkgs.rxvt-unicode-unwrapped.overrideAttrs (oldAttrs: rec {
    pname = oldAttrs.pname;
    version = "9.30";
    name = "${pname}-unwrapped-${version}";
    src = pkgs.fetchurl {
      url = "http://dist.schmorp.de/rxvt-unicode/Attic/rxvt-unicode-${version}.tar.bz2";
      sha256 = "0badnkjsn3zps24r5iggj8k5v4f00npc77wqg92pcn1q5z8r677y";
    };
  }));
```
