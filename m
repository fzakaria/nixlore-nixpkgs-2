From: "broccoli-is-healthy" <broccoli-is-healthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i18n.extraLocaleSettings does not behave as expected
Date: Sun, 30 Jan 2022 15:46:17 +0000
Message-ID: <157411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157411
X-GitHub-Login: broccoli-is-healthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Bug description
`i18n.extraLocaleSettings` does not set right values for the locale settings. I have pretty weird setup because I want my system to be in en_US, but I want a sane date format so I set `LC_TIME` to en_GB, and because I'm from Czechia I set for ex. `LC_MONETARY` to cs_CZ. But when I run `locale` the locale settings are either en_US or en_GB

### Steps To Reproduce
1. Add these settings to `/etc/nixos/configuration.nix`
```nix
{
  # ...
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_TIME = "en_GB.UTF-8";
      LC_MONETARY = "cs_CZ.UTF-8";
      # Some other settings set to cs_CZ.UTF-8
    };
  };
  # ...
}
``` 
2. `sudo nixos-rebuild switch`
3. reboot
4. see output of `locale`

### Expected behavior
`i18n.extraLocaleSettings` should set the right values for the locale settings   

### Additional context
Here is my output of `locale`:

```console
[user@system:~]$ locale
LANG=en_US.UTF-8
LC_CTYPE="en_US.UTF-8"
LC_NUMERIC=en_GB.UTF-8
LC_TIME=en_GB.UTF-8
LC_COLLATE="en_US.UTF-8"
LC_MONETARY=en_GB.UTF-8
LC_MESSAGES="en_US.UTF-8"
LC_PAPER=en_GB.UTF-8
LC_NAME="en_US.UTF-8"
LC_ADDRESS="en_US.UTF-8"
LC_TELEPHONE="en_US.UTF-8"
LC_MEASUREMENT=en_GB.UTF-8
LC_IDENTIFICATION="en_US.UTF-8"
LC_ALL=
```

### Notify maintainers
@edolstra (sorry if I should have tagged somebody else) 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(broccoli): `"home-manager"`
 - channels(root): `"nixos-21.11.335526.6c4b9f1a2fd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157411
