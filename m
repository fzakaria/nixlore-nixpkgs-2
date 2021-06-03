From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/test-driver: add shell_interact
Date: Thu, 03 Jun 2021 09:32:32 +0000
Message-ID: <125372.c853731341@nixpkgs.nixlore.dev>
In-Reply-To: <125372@nixpkgs.nixlore.dev>
References: <125372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125372#issuecomment-853731341
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I share these concerns, but I don't think we should block this work as improving debugging is crucial and exposing this as public makes sense (to me).
> 
> yes, debugging is crucial and i wouldn't make a big deal about finding the perfect implementation but in my naive mind it should be easy to define
> 
> ```python
> def interact(m: Machine) -> void:
>   m.connect()
>   telnet = telnetlib.Telnet()
>   telnet.sock = m.shell  # type: ignore        
>   telnet.interact()
> ```
> 
> on the path that results in the python repl and mention the function in the docs? if this is not possible for good reasons i turn in, but if it is possible, then it also seems cleaner to me.

I prefer functional style as well, but for sake of consistency, it's better that either whole Machine API uses OOP or FP style. A good place to change that is in https://github.com/NixOS/nixpkgs/pull/125418
