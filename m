From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Fri, 17 Mar 2023 23:00:11 +0000
Message-ID: <209870.c1474492037@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1474492037
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [`openldap` test failure](https://hydra.nixos.org/build/213049578/nixlog/41/tail) appears to be a known-nondeterministic test.  Here's a situation where simply adding `--host` to `configureFlags` caused it to fail:

- https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1136492131
- https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1136495781

`staging-small` appears [to be affected by this too](https://hydra.nixos.org/eval/1792071).
