From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.11.26 -> 2020.5.28
Date: Sun, 31 May 2020 17:45:48 +0000
Message-ID: <89164.c636504168@nixpkgs.nixlore.dev>
In-Reply-To: <89164@nixpkgs.nixlore.dev>
References: <89164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89164#issuecomment-636504168
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a question, I pass runtimeDeps into clojure instead of using clojure's argument `ps` https://github.com/NixOS/nixpkgs/pull/89164/files#diff-745b71166205f5309e101521f5e9148bR17, so that can be simplified to `python3.withPackages(ps: runtimeDeps);` but more importantly I'm not sure if this correct according to nix or we must use packages from function argument.

I think you mean ["closure"](https://en.wikipedia.org/wiki/Closure_(computer_programming)). [Clojure](https://clojure.org/)'s a programming language.

I guess this works because the packages that `python3.withPackages` will feed to the function it gets passed are the same ones as `python3.pkgs` anyway (or aren't they? I'm unsure), so the whole thing will evaluate to the same value in a different way. Whether it's good style, I don't know. It does seem kinda off, now that you point it out.
