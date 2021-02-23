From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Tue, 23 Feb 2021 07:47:31 +0000
Message-ID: <112928.c783981472@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-783981472
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh so, just to be clear. You mean setting `profiledCompiler` to false by default (and not just in stdenv), and leave it up to the end-user to override that in an overlay or something. Is that correct?
> 
> This current proposal, only affects the gcc used in the stdenv (so hopefully anything nix itself uses to build), and leaves the optimizations on for the rest (my idea was: if you're doing software development and you want local gcc to go as fast as possible and not affect your development cycle).

The state of the art is that most people use the gcc from stdenv as this is how shell.nix environments are built - many of them don't even know how to override the compiler from there. So you are making development cycles 10% slower for most people unless we revamp documentation on how to setup a better development environment.
