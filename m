From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: remove hard-coded `allow-query` config setting
Date: Tue, 04 Apr 2023 09:50:47 +0000
Message-ID: <221108.c1495674313@nixpkgs.nixlore.dev>
In-Reply-To: <221108@nixpkgs.nixlore.dev>
References: <221108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221108#issuecomment-1495674313
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @peti the allow-query was implicitly added by the module until this change. Now that it's removed I had to add it by myself to keep the test working.
> > @riotbib sure, will try to do that soonish :)
> 
> Maybe saying it for the 3rd time is a charm: `allow-query { any }` is the DEFAULT SETTING. Specifying that directive is a NO-OP. It does not actually do anything.
> 
> So, if your test requires this option to be specified, then this is totally unexpected behavior and I would like to understand WHY specifying that option makes a difference.

Not a BIND expert but, wouldn't this default depend on which interface/IP do you listen on? See https://github.com/NixOS/nixpkgs/blob/4f4c56d2f13c8b2ecb07d48d2d4552f7542412c5/nixos/tests/containers-next/basic.nix#L40-L61 for the actual code triggering the issue, it can be run locally and tested.
