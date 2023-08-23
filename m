From: "xav-ie" <xav-ie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Conflict between twingate service module and services.resolved.enable settings
Date: Wed, 23 Aug 2023 19:32:08 +0000
Message-ID: <251023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251023
X-GitHub-Login: xav-ie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `twingate` service module conflicts with manual configurations of `services.resolved.enable` when both `twingate` and `networking.networkmanager` are enabled.

### Steps To Reproduce
1. Enable twingate in configuration.nix:
 ```nix
services.twingate.enable = true;
```
2. Set services.resolved configurations explicitly:
```nix
services.resolved = {
  enable = true;
  dnssec = "true";
  domains = [ "~." ];
  fallbackDns = [ "1.1.1.1#one.one.one.one" "1.0.0.1#one.one.one.one" ];
  extraConfig = ''
    DNSOverTLS=yes
  '';
};
```
3. Enable networking.networkmanager:
```nix
networking.networkmanager.enable = true;
```

4. Attempt a system rebuild: nixos-rebuild switch.

### Expected behavior
The system should rebuild successfully, with both `twingate` and `networking.networkmanager` enabled, and `services.resolved` configured as described.

### Screenshots/Actual Behavior
```console
❯ sudo nixos-rebuild switch --flake ~/Projects/mysystem
building the system configuration...
error:
       … while calling the 'head' builtin

         at /nix/store/1rp9mgpy83k4w11gi58hqfcqhk3nnahp-source/lib/attrsets.nix:820:11:

          819|         || pred here (elemAt values 1) (head values) then
          820|           head values
             |           ^
          821|         else

       … while evaluating the attribute 'value'

         at /nix/store/1rp9mgpy83k4w11gi58hqfcqhk3nnahp-source/lib/modules.nix:800:9:

          799|     in warnDeprecation opt //
          800|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          801|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `services.resolved.enable' has conflicting definition values:
       - In `/nix/store/sc3kyglh8w09zg9a1k5vhpqnmyr5ivcs-source/nixos/configuration.nix': true
       - In `/nix/store/1rp9mgpy83k4w11gi58hqfcqhk3nnahp-source/nixos/modules/services/networking/twingate.nix': false
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

### Additional context
I was encountering dns issues. I am not sure if it was because of this package but specifically `analytics.google.com` was resolving to 0.0.0.0 ; I decided to manually set dns per https://nixos.wiki/wiki/Systemd-resolved

### Notify maintainers

@Kranzes 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.11, NixOS, 23.11 (Tapir), 23.11.20230821.91a22f7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/1rp9mgpy83k4w11gi58hqfcqhk3nnahp-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251023
