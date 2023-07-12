From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: allow optional module args
Date: Wed, 12 Jul 2023 20:07:11 +0000
Message-ID: <240436.c1633137988@nixpkgs.nixlore.dev>
In-Reply-To: <240436@nixpkgs.nixlore.dev>
References: <240436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240436#issuecomment-1633137988
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately there's a bug with this change.

Consider this module

```
{ a ? false, lib, ... }: {
  options = {
    result = lib.mkOption {};
  };
  config = {
    _module.args.a = true;
    result = a;
  };
}
```

This is expected to work, such that `config.result` is `true`. However, with this PR we get an infinite recursion.

As far as I can tell this is impossible to implement, at least with the current language and built-in functions, so we should probably forbid it.

I've made a PR to add the test, #243139, which also has an explanation of the problem:

When the default is needed, we currently fail to do what the users expect, as we pass our own argument anyway, even if it *turns out* not to exist.

The reason for this is that we don't know at invocation time what is in the _module.args option. That value is only available *after* all modules have been invoked.

Hypothetically, Nix could help support this by giving access to the default values, through a new built-in function.
However the default values are allowed to depend on other arguments, so those would have to be passed in somehow, making this not just a getter but something more complicated.

At that point we have to wonder whether the extra complexity is worth the cost.
Another - subjective - reason not to support it is that default values contradict the notion that an option has a single value, where _module.args is the option.
