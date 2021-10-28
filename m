From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nixos manual: nixos-rebuild switch to clear boot entries
Date: Thu, 28 Oct 2021 19:49:54 +0000
Message-ID: <143230.c954150628@nixpkgs.nixlore.dev>
In-Reply-To: <143230@nixpkgs.nixlore.dev>
References: <143230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143230#issuecomment-954150628
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Elsewhere someone pointed out that `nix` doesn’t know anything about `nixos`, so it would be a odd inversion of abstractions.
> 
> If anything, `nixos-rebuild` should learn about removing old entries.
> 
> (In fact, I would prefer that: A way to clean up my boot menu without running a full GC on `/nix/store`).

Yes you are right, nix-collect-garbage is a nix-thing, I overlooked that. So maybe a separate command line tool, something like `nixos-boot`? Ideally we would have a `nixos` executable which unifies as of the nixos specific stuff, but that's for another day..
It feels very unintuitive to run `nixos-rebuild` for this.. 

edit: to clarify, I am certainly in favour of this pr! Its always better to document even suboptimal things.
