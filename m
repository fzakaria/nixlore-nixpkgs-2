From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Mon, 30 Nov 2020 20:28:03 +0000
Message-ID: <97023.c736023881@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-736023881
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I kinda get it, but I think that's a good discussion for another time :smiley: 

Regarding introducing syntactic sugar, I thought long and hard about this now, and am coming to the conclusion that we should not do it.

The main insight I had was that `_module` doesn't have a `_` at the start because it's for module-internal things, but rather to avoid clashing with option names. While @roberth pointed out that we don't have a `checks` option at the root, these options are added to submodules as well. So introducing sugar for this could cause problems for any module or submodule which has a `checks` option. While there is no such option in nixpkgs, we can't be sure that users don't have one on their own.

In addition, syntactic sugar would interact in non-optimal ways with submodules: You can't do
```nix
{
  myServices.foo.checks.portConflict.enable = lib.mkForce false;
}
```
because due to how submodules are implemented (for the default of `shorthandOnlyDefinesConfig = true`), this turns into `config.checks = ...`, which is not right, and as far as I can see, there's no reasonable way to make this work nicely. So people would still have to use `_module.checks` in such a case anyways.

---

In other news, it turns out that `triggerPath` isn't needed at all, so I'll remove that.

I'll also do the renaming from `_module.assertions` to `_module.checks`

And I think after that this PR should be about ready.
