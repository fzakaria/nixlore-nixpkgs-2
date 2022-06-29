From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LDAP: NSLCD.conf File not generated if extraConfig more than one line long
Date: Wed, 29 Jun 2022 23:08:50 +0000
Message-ID: <179641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179641
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to get a nixos box setup with LDAP authentication provided by an AD domain controller.

I have noticed that /run/nslcd and children do NOT get generated if the value of `users.ldap.daemon.extraConfig` contains more than one line

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use a config similar to this:
```
  users.ldap = {
    enable = true;
    base = "dc=domain,dc=tld";
    server = "ldap://ad.domain.tld";
    loginPam = true;
    nsswitch = true;
    bind.distinguishedName = "user@domain.tld";
    bind.passwordFile = "/root/binddn.passwd";
    daemon = {
      enable = true;
      extraConfig = ''
        bindpw super_secret_password
        some_other setting
      '';
    };
  };
```
2. Use `nixos-rebuild `test
3. Notice `/run/nslcd` does not exist
4. Delete `some_other setting` from `extraConfig` and make it have only one (1) line
5. Re run `nixos-rebuild test`
6. Notice `/run/nslcd/*` exist

### Expected behavior
The `/run/nslcd/*` folder and subfiles should generate even for multi line extraConfig options

### Additional context
Trying to setup LDAP authentication on a nixos workstation.

I have bundled the system config in a basic flake which is pinned to nixpkgs release 22.05

Again, nixpkgs version is `release-22.05`

### Notify maintainers

@roberth @lheckemann @aanderse (Pinging because y'all seem to be involved in the ldap.nix file)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.49, NixOS, 22.05 (Quokka), 22.05.20220626.cd90e77`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179641
