From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 05 Oct 2022 01:29:37 +0000
Message-ID: <194345.c1267799994@nixpkgs.nixlore.dev>
In-Reply-To: <194345@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#issuecomment-1267799994
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall I guess I'm a bit unclear on the use case for this being in nixpkgs

The argument is just that this is a useful function, for working with a "core" Nix functionality, which ought to be generally available.

> I'm also a bit unsure about the use of recursive nix 

I wouldn't call it recursive nix -- it uses `nix-store --dump` and `nix-hash`. The former creates a NAR file and the latter hashes it. These are "utility" functions which happen to reside inside `nix-store` and `nix-hash` executables, and could be replaced with other tools. There's certainly no derivation building going on here.
* For `nix-store --dump`: I looked around for a simple standalone tool to make NAR archives, but couldn't find one.
* For `nix-hash`: any sha256 hashing tool would work, but I wanted to create the non-standard `sha256:XXX` style hashes which Nix uses, to match the behavior of `nix copy`.

> If `nix copy` can be made to work inside a derivation I think that's a better approach. 

I found `nix copy` was trying to access the internet, even though I was just trying to do `--to file://$out`. Running with `--impure` didn't fix it, it seemed confused that the Nix DB wasn't available.
