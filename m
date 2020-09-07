From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `types.orderOf`
Date: Mon, 07 Sep 2020 20:41:04 +0000
Message-ID: <97392.c688504216@nixpkgs.nixlore.dev>
In-Reply-To: <97392@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392#issuecomment-688504216
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I guess I can make this a library function in addition as well, though the algorithm is really just a simple wrapper around `lists.toposort`.

I think it makes sense for it to be a type, because that's the most convenient way to use it. It takes care of a bunch of boilerplate:
- The type returns an ordered list of the result already (in contrast with `attrsOf`), so the module author doesn't need to call the sorting function where it's used. This also saves the module author from having to throw an error for cycles.
- The submodule type for the `data`, `before` and `after` options is very generic and makes sense in all DAG's. By having this predefined the module author doesn't need to create those options themselves.
