From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Sun, 26 Mar 2023 16:01:16 +0000
Message-ID: <206983.c1484141867@nixpkgs.nixlore.dev>
In-Reply-To: <206983@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#issuecomment-1484141867
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tried following [NixOS wiki](https://nixos.wiki/wiki/Overlays) to override `social-auth-app-django` in an overlay. However, neither overriding `netbox` or just override `python3` package works for me.
> 
> Is this because `python3` has already be overriden by this package?
>
> https://github.com/NixOS/nixpkgs/blob/297c4f66bafbe65e8b27fe914c9aaa625bce2a18/pkgs/servers/web-apps/netbox/default.nix#L11-L15

It is, this is a limitation of how python's `packageOverrides` work in `nixpkgs`. I've run into this issue before, and just opened https://github.com/NixOS/nixpkgs/pull/223268 with a workaround to allow overrides to work as expected.

Until then, an easy but hacky workaround (without changing nixpkgs) is to also put `django = super.django_4` into your own package overrides, and then disable python's overriding functionality entirely so the snippet you linked can't change it back (e.g. by doing `let python3 = (python3.override { (your package overrides) }) // { override = _: python3 } in ...`).
