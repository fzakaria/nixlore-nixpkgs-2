From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-maps: fix wrapper to include python dependencies
Date: Sat, 13 Mar 2021 16:06:54 +0000
Message-ID: <116209.c798562391@nixpkgs.nixlore.dev>
In-Reply-To: <116209@nixpkgs.nixlore.dev>
References: <116209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116209#issuecomment-798562391
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it prevents a caller accidentally passing in different versions of python for the python3 and python3Packages arguments?

Excactly.

> I assume `python3Packages` is better if you don't actually need `python3` itself in the inputs?

I still prefer `python3` cause when you override python packages you actually override `python3`: https://nixos.org/manual/nixpkgs/unstable/#faq. And you might need `python3` in the expression at a later point, then everyone overriding it will have to change `python3Packages` to `python3`. But I think it's a question of personal taste.
