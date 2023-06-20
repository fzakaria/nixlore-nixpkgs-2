From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Tue, 20 Jun 2023 11:22:33 +0000
Message-ID: <207187.c1598593307@nixpkgs.nixlore.dev>
In-Reply-To: <207187@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#issuecomment-1598593307
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess another problem with `mkRenamedOptionModule`s in `freeformType` submodules is that the old option is still left in the resulting config, so you end up with duplicates.

What if instead of returning the usual `config` from a submodule, we could make it return anything. We could make `evalModules` return `{ config = _module.return or config; }`, such that an assertion module can come in and change things up as needed, ie set `{ _module.return = { config = removeAliases (config._module.filteredAttrs) config; check = runChecks config._module.checks; }; }`.
A module could import that logic into the settings module and then do

```nix
config = mkIf cfg.enable {
  _module.checks = [ services.foo.settings.checks ];
  systemd.services.foo = fooService services.foo.settings.config;
}
```

My main objection with this is that it normalizes the in-band handling of checks, whereas I think handling them outside of `config` would be nicer.
Maybe treating the checks as first class is actually better, because at least it's not a weird special case where you have to go through `options`. It all depends on how well we could make the handling of checks through options and types work.

Should that stop us from implementing `_module.return` to unblock both of your use cases? I don't know.
 - Automatically remove aliases from the config file value composably (`filteredAttrs`?)
 - Implement checks|

I have to leave it at this for now, though I feel like I'm going to have to elaborate some things.
