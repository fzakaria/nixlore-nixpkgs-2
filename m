From: "kofoyo" <kofoyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc locales cause nixos-rebuild to fail
Date: Tue, 28 Jun 2022 21:05:48 +0000
Message-ID: <179486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179486
X-GitHub-Login: kofoyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build the system with the config below

### Build log
[the full log](https://gist.github.com/kofoyo/b58d1a03876904ceb485dc633a76f91d)
```
[...]
zu_ZA/ISO-8859-1 \
Error: unsupported locales detected:
en_US.utf8/UTF-8 \
You should choose from the list above the error.
error: builder for '/nix/store/h4vpgld9amjy8b8fr3y5cnlrnakihfja-glibc-locales-2.34-210.drv' failed with exit code 1
```
This is where the error message comes from. But there hasnt been changed anything recently.

### Additional context
nixos-channel UNSTABLE
configuration.nix :
```
[...]
  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.utf8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.utf8";
    LC_IDENTIFICATION = "de_DE.utf8";
    LC_MEASUREMENT = "de_DE.utf8";
    LC_MONETARY = "de_DE.utf8";
    LC_NAME = "de_DE.utf8";
    LC_NUMERIC = "de_DE.utf8";
    LC_PAPER = "de_DE.utf8";
    LC_TELEPHONE = "de_DE.utf8";
    LC_TIME = "de_DE.utf8";
  };
```
(This configuration was created by the gui installer and worked fine so far.)
If I change the locales to uppercase- Stings it also fails, but with a different error message:
```
building Nix...
building the system configuration...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LC_ADDRESS = "de_DE.utf8",
	LC_NAME = "de_DE.utf8",
	LC_MONETARY = "de_DE.utf8",
	LC_PAPER = "de_DE.utf8",
	LC_IDENTIFICATION = "de_DE.utf8",
	LC_TELEPHONE = "de_DE.utf8",
	LC_MEASUREMENT = "de_DE.utf8",
	LC_TIME = "de_DE.utf8",
	LC_NUMERIC = "de_DE.utf8",
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_US.UTF-8").
bsdtar: Failed to set default localebsdtar: Failed to set default locale

bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
bsdtar: Failed to set default locale
leaving systemd-boot 250.4 in place (250.4 is not newer)
activating the configuration...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LC_ADDRESS = "de_DE.utf8",
	LC_NAME = "de_DE.utf8",
	LC_MONETARY = "de_DE.utf8",
	LC_PAPER = "de_DE.utf8",
	LC_IDENTIFICATION = "de_DE.utf8",
	LC_TELEPHONE = "de_DE.utf8",
	LC_MEASUREMENT = "de_DE.utf8",
	LC_TIME = "de_DE.utf8",
	LC_NUMERIC = "de_DE.utf8",
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_US.UTF-8").
setting up /etc...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LC_ADDRESS = "de_DE.utf8",
	LC_NAME = "de_DE.utf8",
	LC_MONETARY = "de_DE.utf8",
	LC_PAPER = "de_DE.utf8",
	LC_IDENTIFICATION = "de_DE.utf8",
	LC_TELEPHONE = "de_DE.utf8",
	LC_MEASUREMENT = "de_DE.utf8",
	LC_TIME = "de_DE.utf8",
	LC_NUMERIC = "de_DE.utf8",
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_US.UTF-8").
reloading user units for root...
/nix/store/fc2fggs4sxplgy9aywbqwrgfs0fpc8vb-set-environment: line 18: warning: setlocale: LC_NUMERIC: cannot change locale (de_DE.utf8)
/nix/store/fc2fggs4sxplgy9aywbqwrgfs0fpc8vb-set-environment: line 21: warning: setlocale: LC_TIME: cannot change locale (de_DE.utf8)
reloading user units for dev0...
/nix/store/fc2fggs4sxplgy9aywbqwrgfs0fpc8vb-set-environment: line 18: warning: setlocale: LC_NUMERIC: cannot change locale (de_DE.utf8)
/nix/store/fc2fggs4sxplgy9aywbqwrgfs0fpc8vb-set-environment: line 21: warning: setlocale: LC_TIME: cannot change locale (de_DE.utf8)
setting up tmpfiles
```




### Notify maintainers
@Ma27 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.49, NixOS, 22.11 (Raccoon), 22.11pre388062.f2537a505d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179486
