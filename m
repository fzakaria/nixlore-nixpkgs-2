From: "tmnvanderberg" <tmnvanderberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: selector 'glibc-locales' matches no derivations
Date: Mon, 14 Mar 2022 20:27:57 +0000
Message-ID: <194568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194568
X-GitHub-Login: tmnvanderberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

While running `nixos-rebuild switch` i get the following output: 

```
building Nix...
building the system configuration...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = "",
        LC_ALL = (unset),
        LC_TIME = "en_AT.UTF-8",
        LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_US.UTF-8").
activating the configuration...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = "",
        LC_ALL = (unset),
        LC_TIME = "en_AT.UTF-8",
        LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_US.UTF-8").
setting up /etc...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = "",
        LC_ALL = (unset),
        LC_TIME = "en_AT.UTF-8",
        LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_US.UTF-8").
reloading user units for tmn...
error: selector 'glibc-locales' matches no derivations
setting up tmpfiles
```
**Steps To Reproduce**

Run `sudo nixos-rebuild switch` with my [config](https://github.com/tmnvanderberg/dotfiles/blob/master/system/configuration.nix).

**Expected behavior**

Locales not broken :)

**`nix-env --version` output**

nix-env (Nix) 2.3.16

**Additional context**

I tried the following to no effect.
```
i18n.defaultLocale = "en_US.UTF-8";
i18n.supportedLocales = ["all"];
```
Removing all packages does not fix the error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194568
