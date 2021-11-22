From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't merge hierarchical options into submodule (or freeform option)
Date: Mon, 22 Nov 2021 15:51:12 +0000
Message-ID: <146882.c975663682@nixpkgs.nixlore.dev>
In-Reply-To: <146882@nixpkgs.nixlore.dev>
References: <146882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146882#issuecomment-975663682
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a bug, but it's very much something we should make easier. If we implement this, we should also implement the same functionality for submodules nested in `attrsOf`'s, because currently you need to do
```nix
{
  # Adding a submodule to `options.foo`, which is an `attrsOf (submodule ...)`
  options.foo = mkOption {
    type = attrsOf (submodule ...);
  };
}
```
It would be nice if something like
```nix
{
  options.foo._ = ...;
  options.foo."*" = ...;
  options.foo."<name>" = ...;
}
```
was supported. This could then of course also be used to declare the option in the first place.
