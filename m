From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: outsource component tests
Date: Wed, 11 Dec 2024 00:22:32 +0000
Message-ID: <155060.c2533334896@nixpkgs.nixlore.dev>
In-Reply-To: <155060@nixpkgs.nixlore.dev>
References: <155060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155060#issuecomment-2533334896
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we could tweak the statistics for home-assistant tests in CI:

I don't like the idea of solving one hack by piling another hack on top of it.
`home-assistant-component-tests = recurseIntoAttrs home-assistant.tests.components;` is a hack with downstream knock-on effects.

This doesn't just have the effect of artificially inflating rebuild counts, but also affects [search results](https://search.nixos.org/packages?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=home-assistant-component-tests) and possibly more.
This package set is a bad nixpkgs citizen.
