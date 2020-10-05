From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid hash validation at pkgs.fetchFromGitHub
Date: Mon, 05 Oct 2020 02:25:43 +0000
Message-ID: <99597.c703363103@nixpkgs.nixlore.dev>
In-Reply-To: <99597@nixpkgs.nixlore.dev>
References: <99597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99597#issuecomment-703363103
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would expect to have an error using the wrong hash.

You must have had some fixed output derivation producing an output with the `0hvj3zqrx5vhbhcszrgd9cczkn97236zfbx7iwjx3grnk556r53c` hash. This is a design decision for the `fetchFromGitHub`'s output to not change on the repo address or revision change. It allows to avoid rebuilds in certain situations at a cost of having occasional problems during the development like the one you've encountered.
