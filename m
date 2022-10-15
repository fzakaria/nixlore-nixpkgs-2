From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: fix build on darwin
Date: Sat, 15 Oct 2022 18:22:45 +0000
Message-ID: <195707.c1279800828@nixpkgs.nixlore.dev>
In-Reply-To: <195707@nixpkgs.nixlore.dev>
References: <195707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195707#issuecomment-1279800828
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's ... _interesting_. Is that a runtime reference to a compiler? https://github.com/wasmerio/wasmer/tree/2.3.0/lib/engine-dylib seems to imply that it is. If so, the resulting package will fail to work if called from an environment without a compiler in its `PATH`. And making this change, it means on darwin it will always go looking for a `clang` while on other platforms it will go looking for a `gcc`.

This sort of "ambient" dependencies isn't very Nix-y, and usually we would make a program's dependencies explicit by referencing the called binary by its absolute path. What do the maintainers think? cc @SCOTT-HAMILTON @Br1ght0ne
