From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: move the systems variable into lib.systems
Date: Tue, 20 Apr 2021 01:26:59 +0000
Message-ID: <119913.c822902277@nixpkgs.nixlore.dev>
In-Reply-To: <119913@nixpkgs.nixlore.dev>
References: <119913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119913#issuecomment-822902277
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> I don't understand why we need this arbitrary list at all. But I suppose I don't understand many things about flakes.
> 
> Check out `pkgs/top-level/release-lib.nix` which is probably a better place to coordinate how this stuff should work.

Almost every flake uses the list, a copy is in [flake-utils](https://github.com/numtide/flake-utils) and is used by the Nixpkgs Flake to build up the systems list. Since it is used by almost every Flake in existence, it makes sense to expose it in Nixpkgs.

Also, unfortunately, to import pkgs in a Flake already requires having the system attribute set. In this case, it's a chicken-and-egg situation.
