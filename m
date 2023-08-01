From: "dmoonfire" <dmoonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Tue, 01 Aug 2023 00:31:37 +0000
Message-ID: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461
X-GitHub-Login: dmoonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I recently updated my system and then AdGuardHome ceased to work.

```
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/12303c652b881435065a98729eb7278313041e49' (2023-07-22)
  → 'github:nixos/nixpkgs/e6ab46982debeab9831236869539a507f670a129' (2023-07-29)
```

The error message in the flake is:

```
adguardhome[22723]: 2023/07/31 19:17:16 [error] Couldn't get logging settings from the configuration: yaml: unmarshal errors:
adguardhome[22723]:   line 7: cannot unmarshal !!seq into filtering.BlockedServices
adguardhome[22723]:   line 28: cannot unmarshal !!seq into filtering.BlockedServices
adguardhome[22723]:   line 85: cannot unmarshal !!seq into filtering.BlockedServices
```

Originally I thought it was because /nix/store/*AdGuardHome.yaml is a JSON file, but it appears it is always that way. I'm not entirely sure what is missing to produce that error. I had a `services.adguardhome.settings` set up for rewriting, but commenting that out continued to produce the error so it doesn't seem to be that.

```
  services.adguardhome = {
    enable = true;
    openFirewall = true;
    allowDHCP = true;
    settings.bind_host = "0.0.0.0";
    settings.bind_port = port;
  };
```

### Steps To Reproduce

1. Set up AdGuardHome using the above stanza.
2. Start up the service.

### Expected behavior

It would start up and protecting my location from the evils of surveillance capitalism.

### Screenshots

N/A

### Additional context

N/A

### Notify maintainers

- @r-ryantm 
- @numkem
- @iagoq
- @rhoriguchi

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246461
