From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make it easier to globally disable pam auth factors for services
Date: Wed, 16 Mar 2022 04:17:37 +0000
Message-ID: <164357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164357
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using options such as `security.pam.u2f.enable`, all services will now be configured to allow using u2f as a mean to authenticate oneself.

This means for instance that it becomes possible to unlock your computer simply by having a u2f device plugged-in.

### Steps To Reproduce

1. Set `security.pam.u2f.enable` and `security.pam.u2f.control = "sufficient"`.
2. Lock your session.
3. Unlock your session by touching your u2f key.

### Expected behavior

It should be possible to disable/enable `u2fAuth` for all PAM services globally and override this value per service.

### Screenshots
N/A

### Additional context

I currently "abuse" the type-merging feature of the module system to override the default value of `u2fAuth` and `yubicoAuth` for pam services:
``` nix
{ lib, ... }:

{
  options.security.pam.services = with lib; mkOption {
    type = types.attrsOf (types.submodule {
      # Instead of overriding options.*.default, set it in the config section of the module
      config.u2fAuth = mkDefault false;
      config.yubicoAuth = mkDefault false;
    });
  };

  config = {
    # Authentication with a u2f device is sufficient for these services
    security.pam.services = {
      su.u2fAuth = true;
      sudo.u2fAuth = true;
      sshd.u2fAuth = true;
      polkit-1.u2fAuth = true;
    };
  };
}
```

### Notify maintainers

@Mic92

Not sure who maintains the PAM module given the history, lack of `meta.maintainers`, and a missing `CODEOWNERS` entry.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
Irrelevant
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164357
