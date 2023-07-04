From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Tue, 04 Jul 2023 21:11:19 +0000
Message-ID: <235230.c1620747654@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#issuecomment-1620747654
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs For the empty string bit, I would like to take a step back. I think the most realistic goal is *not*

> Nixpkgs and GNU config agree on normalizations

but

> Nixpkgs normal forms are also GNU config normal forms

This allows:

1. GNU config might normalize different for compatibility reasons
2. GNU config might accept things (either at all, or as normal forms) we won't (either at all, or normal forms)

Also long as Nixpkgs only sends GNU config ones that we've normalized (according to our rules), then the above should be sufficient.
