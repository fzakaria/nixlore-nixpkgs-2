From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 19:07:37 +0000
Message-ID: <144197.c958086989@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-958086989
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > + nix-build check.nix -A fetchurl --no-out-link --check
> > error: unexpected EOF reading a line
> > ```
> 
> This sounds like [NixOS/nix#3605](https://github.com/NixOS/nix/issues/3605); was it the source of all of the failures?

Yeah. Nix 2.4 failed to build, so it cascaded and caused almost everything else to fail. That the problem is transient (per that issue) is probably why running it again succeeded. I may have gotten lucky my first time on aarch64-darwin.
