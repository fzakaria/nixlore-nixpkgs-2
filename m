From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: init at 0.5.0
Date: Mon, 21 Sep 2020 22:33:08 +0000
Message-ID: <97245.c696414167@nixpkgs.nixlore.dev>
In-Reply-To: <97245@nixpkgs.nixlore.dev>
References: <97245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97245#issuecomment-696414167
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Given the amount of work that's gone into solving this problem (here and here) my gut feeling is that `fetch-mix-deps` isn't going to be pure enough to make it into nixpkgs.

As an author of that script I can say a little about it. Right now the approach I took is **only** safe way to fetch deps. By safe I mean that it is future proof, as Mix do not have any guarantees about `mix.lock` format, we cannot parse that file reliably. But if we assume that `mix.lock` is present in the repo, and we know it hash, then `mix` **guarantee** that it will be constant (reproducible) output (that is the whole idea of lock files in the first place), however I am not sure how it will behave in case of updated Hex releases, but these have so small window that it shouldn't be a problem. So this one should work in Nix-compatible way.
