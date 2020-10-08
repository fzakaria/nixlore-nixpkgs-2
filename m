From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Thu, 08 Oct 2020 08:10:06 +0000
Message-ID: <93450.c705406413@nixpkgs.nixlore.dev>
In-Reply-To: <93450@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#issuecomment-705406413
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ofBorg eval fails:
> > undefined variable 'serverName' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/packet-spot-eval-2/nixos/modules/services/misc/mediatomb.nix:264:33
> 
> Thanks and sorry, I was sleeping...

Absolutely no need to apologize :) The iteration speed here is already breakneck for open source standards ;)

> I don't understand why I don't reproduce this... When running either the build
> or the tests locally (because I did run them ;) [1]

Yeah this is a bit confusing at first: Its not about the build, but the evaluation. ofBorg tries to evaluate all of nixpkgs, while the simple build only lazily evaluates whatever it needs.

To avoid these issues, I have this hook in my `nixpkgs/.git/hooks/pre-push`:

```
#!/bin/sh
echo "Checking evaluation";
exec nix-env -f . -qaP --meta --json --drv-path --show-trace >/dev/null
```

I think its not quite the same ofBorg does, but it usually catches evaluation errors.

> It's not clear to me why `{name}` evals but `{serverName}` does not. I have
> added a `{cfg.serverName}` and pushed as a tryout.

Looks like that worked.

> [1] Then again, I don't understand either why I have the following error locally
> (fairly recent) and this does not show up in the output build in the first
> place:
> 
> ```
> error: Alias spidermonkey is still in all-packages.nix
> (use '--show-trace' to show detailed location information)
> ```
> 
> To work around this ^ (which i know is not so great ¯_(ツ)_/¯), I have locally
> removed `spidermonkey` from the `buildInputs` from the `mediatomb` derivation
> itself (and then build and tests are no longer blocked).

This is because `spidermonkey` is defined in both `pkgs/top-level/aliases.nix` (as an alias to `spidermonkey_68`) and `pkgs/top-level/all-packages.nix` (as an alias to `spidermonkey_38`). I'm not sure what is going on there. As far as I'm aware, `aliases.nix` is for name aliases `(black = python3.pkgs.black)` while version aliases `spidermonkey = spidermonkey_68` are usually kept in all-packages. 

That knowledge might be outdated, but either way one of the aliases should be removed.

This doesn't show up in ofBorg because this actually *is* a build error, not an eval error (and it didn't try to build `mediatomb` here).
