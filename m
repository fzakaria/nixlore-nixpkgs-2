From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support more network interface types in systemd-initrd
Date: Fri, 23 Feb 2024 18:23:13 +0000
Message-ID: <251388.c1961793810@nixpkgs.nixlore.dev>
In-Reply-To: <251388@nixpkgs.nixlore.dev>
References: <251388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251388#issuecomment-1961793810
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For ipvlan/ipvtap, it looks like there are no corresponding `networking.*` options. ~The intent of this issue is to achieve parity between scripted networking and networkd in stage 1 for the `networking.*` options, so that we can deprecate scripted networking.~ (See edit.) Since there is no scripted networking support for ipvlan/ipvtap, I think we're good there.

Of course, it would be great to have ipvlan/ipvtap working in initrd with networkd.

[EDIT] Yeesh, here I am misunderstanding my own issue text. The `networking.*` options aren't fully supported in scripted networking + initrd anyway. So this issue is _really_ about making sure all the `networking.*` abstractions that work for systemd in stage 2 _also_ work in stage 1. We're still good there for ipvlan/ipvtap, but since there is no `networking.*` abstraction, it might be a little tricky for a user to configure ipvlan/ipvtap in initrd. If you get it working, can you share an example config?
