From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mkEnabledOption
Date: Sun, 09 Aug 2020 11:30:41 +0000
Message-ID: <94983.c671040478@nixpkgs.nixlore.dev>
In-Reply-To: <94983@nixpkgs.nixlore.dev>
References: <94983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94983#issuecomment-671040478
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I understand but I would not reason on the name of the option there because this is no longer done for `mkEnableOption` which is now also used to make options without `"enable"` in their name like: `debug`, `trace`, `openFirewall`, ... So, like in those, the "disable" in `mkDisableOption` would not refer to the name of the option (eg. `openFirewall`, `enforce`, ...) but to its intent : to let the user disable something.

Moreover, I would stick to the `enable` option-name convention instead of introducing `disable` options (of which I can't found a single one in Nixpkgs) because this facilitates any potential future change of the default, and avoid the cognitive overhead of a double negation like `disable = false`.

This other name can be found in `nixos/modules/services/networking/i2pd.nix`:
```
mkEnableTrueOption = name: mkEnableOption name // { default = true; };
```

To be truly option-name and option-intent agnostic we could have a `mkFalseByDefaultOption` and rename `mkTrueByDefaultOption`, but this is longer, could not wrap `description` with `Whether to enable`, and at this point I think would not be clearer than a direct option declaration.
