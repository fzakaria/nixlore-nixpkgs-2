From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: wrap lib.generators.toINIWithGlobalSection in pkgs.formats.ini
Date: Thu, 25 Jan 2024 18:48:24 +0000
Message-ID: <228051.c1910791596@nixpkgs.nixlore.dev>
In-Reply-To: <228051@nixpkgs.nixlore.dev>
References: <228051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228051#issuecomment-1910791596
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just finally gathered the spoons to work on this and started off with the type checking code that allows to specifically write tests to check for type failures.
The idea was to write something like this:

```nix
iniNestedAttrs = shouldFail
  (formats.ini {})
  {
    # ini can only be nested a single layer for the sections
    foo = { bar = { baz = 3; }; };
  };
```

However I've run into an impasse *specifically for the negative tests* because [the nixpkgs `attrsOf` does not validate its elements](https://github.com/NixOS/nixpkgs/blob/352e7d330a26cb113d0493046cfeb1aea268b127/lib/types.nix#L566C15-L566C22). With pretty much all generators being either attrsets or [lists (which suffer the same problem)](https://github.com/NixOS/nixpkgs/blob/352e7d330a26cb113d0493046cfeb1aea268b127/lib/types.nix#L536) I don't see a good way of handling this currently. Handling it outside the type system itself doesn't sound feasible (since it's the type system we want to checking) so the only other solution would be to either manually recurse into that structure which seems a little out of proportion or trigger a deep type check but I wouldn't know how to do that.

So this means that type checking in the tests will, as far as I understand, be limited to custom modules as will be the case for the ini with global section, however there's nothing to actually catch anything nested other than actually running code, however `tryEval` doesn't seem to be able to catch the kind of errors that `generators.mkValueStringDefault` generate when faced with attrsets where strings are expected.

My current WIP is over at [7efb7c78827a07ab550d1cfdd6facf21474c69c5](https://github.com/benaryorg/nixpkgs/commit/7efb7c78827a07ab550d1cfdd6facf21474c69c5). It also does change a few other things about how the functions are structures, allowing for instance to carry the name of the test all the way through for better error messages during development.
I'll stop working on those negative tests for now, instead actually getting the basic functionality going.
