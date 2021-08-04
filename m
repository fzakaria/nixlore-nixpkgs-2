From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 04:56:13 +0000
Message-ID: <132617.c892362432@nixpkgs.nixlore.dev>
In-Reply-To: <132617@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#issuecomment-892362432
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the goal? If to be minimal is there a path to use busybox instead of bash?

In practice I found we were using _nix-shell_ to have a reproducible environment, but _stdenv_ was bringing and doing a lot of stuff.  I just wanted the ability to declare environment variables & a list of packages.
(Might need to expand slightly to setup-hooks for setting stuff like language paths like bundler or Java's classpath)

I want to showcase an ultra-minimal mkShell (in fact the real mkShell should probably be built on-top of this), where one lists only a set of packages. 

The whole notion of `buildInputs` vs. `propagatedBuildInputs` is unnecessary is you are writing a shell. You are never planning to build the derivation.
