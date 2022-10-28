From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Fri, 28 Oct 2022 18:52:49 +0000
Message-ID: <197547.c1295344081@nixpkgs.nixlore.dev>
In-Reply-To: <197547@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#issuecomment-1295344081
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re `class`, I think this is a good idea

Cool. I don't really like the name I came up with. I've also considered `kind`, but I feel that's too tied to `value : (type : kind)`, although we don't have that here. `sort` seemed ugly but I'd be easily convinced. Maybe there's a better word?

> but it doesn't really make sense to pass it in `specialArgs`.

It is conveniently low overhead when it comes to most evalModules calls (submodules), but I have not made a measurement.

> this is setting opinionated policy

That is exactly the intent. Some things shouldn't be left to opinion.
This seems to be where we disagree.

> rather than providing composable mechanism

We already have this, and a `map` based solution can still be used as desired. As such it does not enforce a policy, but merely encourages it.

----------

Final question

If we have
 - `nix run` = `nix run apps.default`
 - `nix devshell` = `nix devshell devShells.default`

then wouldn't it make sense to have
 - `imports = [ flake ];` = `imports = [ flake.nixosModules.default ];`

If you agree, and the module system can't know about flake attributes, we'd need a generic mechanism. I this case the disagreement would be with infinisil.
If you disagree, that choice is a small loss for users and a small win for the ivory tower. We'd have to agree to disagree, and I'll leave this pr open, so that others can form an opinion.
