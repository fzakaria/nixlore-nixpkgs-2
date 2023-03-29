From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 29 Mar 2023 17:01:07 +0000
Message-ID: <218870.c1488972385@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1488972385
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add _aliases_ (forbidden to use from inside Nixpkgs; maybe we can add lib.warn _there_?)

Do you mean aliases using the non-obsolete names? Such as `lispPackages = lib.warn "lispPackages was replaced" lispPackages_obsolete` in `aliases.nix`. This would evolve into `lispPackages = throw "lispPackages was removed"` in the next release.

Are there any features of the current implementation that the new one doesn't support? I'm trying to think how easy will it be for people to switch over. One thing that doesn't work is getting package metadata (description, license etc.) - should we implement it first?
