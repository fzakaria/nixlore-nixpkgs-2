From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: fix type error for haskellPackages
Date: Mon, 01 Feb 2021 10:04:32 +0000
Message-ID: <111534.c770735408@nixpkgs.nixlore.dev>
In-Reply-To: <111534@nixpkgs.nixlore.dev>
References: <111534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111534#issuecomment-770735408
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will not work.. `haskellPackages` is the whole *package set*, containing *all* haskell packages.
Something like `types.attrsOf types.package` should be close, but does not work as is either, because `haskellPackages` also contains things like `ghcWithPackages`(which is itself a function).
