From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextDNS activate
Date: Mon, 10 Apr 2023 20:14:19 +0000
Message-ID: <225634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225634
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I suspect there might be more configuration to use the nextdns package. Currently you need to run `sudo nextdns activate` on boot for it to work.

### Steps to reproduce

- install the package at the system level
- add to `configuration.nix`

```console
services.nextdns = {
    enable = true;
    arguments = [ "-profile" "xxxxxx" "-cache-size" "10MB" ];
  };
```

- log into nextdns setup page to see if it detects a proper config
- when it does not, run `sudo nextdns activate` then refresh the web page.
- It now shows it as working.

So I suspect it may need to be added to the docs with the recommended method. 

Thank you.
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.20, NixOS, 23.05 (Stoat), 23.05.20230321.19cf008`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


@pnelson

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225634
