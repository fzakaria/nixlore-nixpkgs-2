From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Buggy spellCheckerLanguage option in signal-desktop/default.nix
Date: Tue, 16 Feb 2021 22:58:50 +0000
Message-ID: <113346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113346
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
One can change the signal-desktop app language with the `spellcheckerLanguage` argument in signal-desktop/default.nix.
The nix script assumes that all possible couple values of (`shortName`, `dictFileName`) are of the form `("aa-bb", "aa_BB")`, like `("de-de", "de_DE")`, which is not true: french variants doesn't follow this rule: `("fr-any", "fr-toutesvariantes")`.
Given this assumtion, the nix script cuts the `aa_bb` on the `_` then reassembles them with a `-` and lowercases the second value.
Giving `fr-toutesvariantes`, I got `error: list index 1 is out of bounds` because the split on `_` could not happen.
I had to give `fr_ANY` (or `fr_any`) for having as a result `fr-any`.

A possible solution would be to change the argument value `spellcheckerLanguage` to the `shortName` of the dictionary instead of its `dictFileName` attribute.
Maybe we could add another argument like this to override the already-in-place one and deprecate it.

I'm new to NixOS and Nix so I'm not sure how to do it.

### Steps to reproduce
Lookup pkgs/development/libraries/hunspell/dictionaries.nix, L556-L600
Lookup pkgs/applications/networking/instant-messengers/signal-desktop/default.nix, L10-L25

Try this overlay to nixpkgs : (which will work even if "fr_ANY" doesn't match anything)
```
      signal-desktop = super.signal-desktop.override { spellcheckerLanguage = "fr_ANY"; };
```

Try this overlay to nixpkgs : (which will not work even if "fr-toutesvariantes" matches a `dictFileName`)
```
      signal-desktop = super.signal-desktop.override { spellcheckerLanguage = "fr-toutesvariantes"; };
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.93, NixOS, 20.09.2839.8230a316357 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2839.8230a316357"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113346
