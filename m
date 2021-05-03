From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrap: init at 0.3.1
Date: Mon, 03 May 2021 06:24:32 +0000
Message-ID: <121563.c831049386@nixpkgs.nixlore.dev>
In-Reply-To: <121563@nixpkgs.nixlore.dev>
References: <121563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121563#issuecomment-831049386
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg complains

> while evaluating anonymous function at <…>/pkgs/applications/radio/gnuradio/wrapper.nix:1:1
> value is a set while a Boolean was expected

because the new package name `wrap` conflicts with this boolean-only input to gnuradio:

https://github.com/NixOS/nixpkgs/blob/8e4fe32876ca15e3d5eb3ecd3ca0b224417f5f17/pkgs/applications/radio/gnuradio/wrapper.nix#L5-L7

I think it's better to rename that input to e.g. `doWrap` or `withWrapping`. Thoughts @doronbehar?
