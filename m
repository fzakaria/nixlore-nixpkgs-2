From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Thu, 22 Jul 2021 02:19:21 +0000
Message-ID: <103560.c884614520@nixpkgs.nixlore.dev>
In-Reply-To: <103560@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#issuecomment-884614520
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bendlas just tried [62fa08e](https://github.com/NixOS/nixpkgs/commit/62fa08e315fedcf3bc2115c6abbcc18bcd86bdf0). I had to add `git` to `buildInputs` to avoid an error about missing git.

oops, sorry, the fixed hash masked this ..

> After that, it finished building successfully but then I got a hash mismatch for the FOD. Jar file nondeterminism I guess?

That's strange, because if you look into `result`, there shouldn't be a jar file any more, but unpacked `.class` files.

In any case, the commit you mentioned also has `./update.sh`, which should generate `deps.nix` as per clj2nix.

That would have the advantage of sharing artifact downloads with mvn2nix, and in fact having any download caching at all.
