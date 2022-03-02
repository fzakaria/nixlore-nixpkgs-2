From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disallow declaring options named `config` and `options` (and others)
Date: Wed, 02 Mar 2022 18:23:50 +0000
Message-ID: <162398.c1057241548@nixpkgs.nixlore.dev>
In-Reply-To: <162398@nixpkgs.nixlore.dev>
References: <162398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162398#issuecomment-1057241548
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about the `settings` RFC and options inside there that are named upstream like this? Could this cause problems?

Oh damn yeah I didn't think of that, that makes this a bit more tricky..

So I think we can still allow arbitrary option names, but throw an ambiguity error when shorthand syntax is used with a value that could be either a section name or an option name, which then forces the canonical syntax to be used in such cases. While this makes setting options matching a section name a bit annoying (since you have to do `{ config.{config,options,imports,...} = ...; }`, I think that's not too bad if we make sure to rename these options when possible in nixpkgs, but also require explicit confirmation that an option needs to be named like this for other cases. E.g.

```nix
{
  options.options = lib.mkOption {
    # If this is not passed, a warning or an error is thrown
    # This is only needed (and allowed) for options that match a section name
    # The effect of this option is that it requires canonical syntax in ambiguous cases 
    ignoreSectionNameConflict = true;
  };
}
```

This way, we can restrict such options only to where they're really needed with NixOS/rfcs#42
