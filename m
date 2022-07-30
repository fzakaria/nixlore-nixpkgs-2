From: "tmnvanderberg" <tmnvanderberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: selector 'glibc-locales' matches no derivations
Date: Sat, 30 Jul 2022 12:20:42 +0000
Message-ID: <183960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183960
X-GitHub-Login: tmnvanderberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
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

Also, whenever I open a terminal I get

```
error: selector 'glibc-locales' matches no derivations
```

**Steps To Reproduce**

Run `sudo nixos-rebuild switch` with my [config](https://github.com/tmnvanderberg/dotfiles/blob/master/system/configuration.nix).

**Expected behavior**

Locales not broken :)

**Additional context**

I tried the following to no effect. Also some combination of similar settings, as you can see in my config linked above..

```
i18n.defaultLocale = "en_US.UTF-8";
i18n.supportedLocales = ["all"];
```
Removing all packages does not fix the error.

Locale looks like this:
```
❯ locale
locale: Cannot set LC_ALL to default locale: No such file or directory
LANG=en_US.UTF-8
LC_CTYPE="en_US.UTF-8"
LC_NUMERIC="en_US.UTF-8"
LC_TIME=en_AT.UTF-8
LC_COLLATE="en_US.UTF-8"
LC_MONETARY="en_US.UTF-8"
LC_MESSAGES="en_US.UTF-8"
LC_PAPER="en_US.UTF-8"
LC_NAME="en_US.UTF-8"
LC_ADDRESS="en_US.UTF-8"
LC_TELEPHONE="en_US.UTF-8"
LC_MEASUREMENT="en_US.UTF-8"
LC_IDENTIFICATION="en_US.UTF-8"
LC_ALL=
```


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.126, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(tmn): `"nixos-22.05-22.05.1806.e732e1fdbf7"`
 - channels(root): `"nixos-21.11.337967.573603b7fdb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183960
