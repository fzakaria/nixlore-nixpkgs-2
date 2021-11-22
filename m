From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't merge hierarchical options into submodule (or freeform option)
Date: Mon, 22 Nov 2021 16:29:01 +0000
Message-ID: <146882.c975699089@nixpkgs.nixlore.dev>
In-Reply-To: <146882@nixpkgs.nixlore.dev>
References: <146882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146882#issuecomment-975699089
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here `x` is an option declaration, not just a config definition.

I actually know a use case for this, which I've encountered in the pre-commit-hooks.nix project, where you can generally do everything in the part of the tree that builds the config file, but some hooks have interesting options that you want to model. These are currently unintuitive to write and I don't know if they'd even end up in the docs. It's like `config.systemd.services` vs `config.services`, except the balance is such that you rarely need `services`. Here's an example in terms of `systemd`, so you don't need to dive into pre-commit-hooks.nix. _I don't think we want this for systemd, because we _do_ want to abstract over its details._ Anyway, it goes like this:

```nix
{
  config.systemd.services.foo = { ... }: {
    options.fooSpecific = lib.mkOption {};
  };
}
```

whereas more natural would be

```nix
{
  options.systemd.services.foo.fooSpecific = lib.mkOption {};
}
```
