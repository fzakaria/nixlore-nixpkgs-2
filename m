From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.doubles.all: reorganize
Date: Thu, 22 Apr 2021 14:36:35 +0000
Message-ID: <119833.c824898565@nixpkgs.nixlore.dev>
In-Reply-To: <119833@nixpkgs.nixlore.dev>
References: <119833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119833#issuecomment-824898565
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean when we do e.g.
> ```
> darwin = filterDoubles predicates.isDarwin;
> ```
> and then in https://github.com/NixOS/nixpkgs/blob/master/lib/tests/systems.nix do
> ```
> testdarwin = mseteq darwin [ "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ];
> ```
> we are testing `isDarwin` does what we expect, but if we write
> ```
> darwin = [ "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ];
> ```
> here we are no longer testing `isDarwin`.

Ah, I see.  So should I just make `all` a big array, with comments to
seperate different OSes maybe, and go back to generating all the smaller
lists?
