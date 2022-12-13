From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bootstrapped-pip: do not assume pip has a postPatch field
Date: Tue, 13 Dec 2022 15:57:27 +0000
Message-ID: <205909.c1348879563@nixpkgs.nixlore.dev>
In-Reply-To: <205909@nixpkgs.nixlore.dev>
References: <205909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205909#issuecomment-1348879563
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `pip` does not necessarily have a `postPatch` field.
> 
> I'm not sure what is that you're doing, but note that this was to make sure bootstrapped-pip stays in sync with pip. So, if you have replaced it with a different derivation you should also remove the `.exe`s that make pip unreproducible.

`poetry2nix` do not necessarily pass a `pip` with such `postPatch`, therefore it broke it. In general, I agree that making `pip` reproducible is good, but I think being comprehensive on what a `pip` would look like in terms of structure would help in the future to protect against breakages.
