From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-unstable: attribute 'initialHashedPassword' missing, even when it is provided
Date: Sat, 11 Jul 2020 05:35:59 +0000
Message-ID: <92910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92910
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

I am using nixops to manage a number of machines, some of which use nixpkgs-unstable.

When deploying a machine with nixpkgs-unstable, I started getting errors stating `error: attribute 'initialHashedPassword' missing`. These are likely linked to a change in the last week or so, as I've been able to deploy the same machine perfectly fine last week.

When run with `--show-trace`, I get:

```
$ HETZNER_ROBOT_PASS=`cat .env` nixops deploy -d hetzner-prod --include ch-misc -I nixpkgs=channel:nixpkgs-unstable --show-trace
building all machine configurations...
error: while evaluating the attribute 'buildCommand' of the derivation 'nixops-machines' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating anonymous function at /home/raghav/dev/coinhako/infraops/nixops/nix/eval-machine-info.nix:371:46, called from undefined position:
while evaluating the attribute 'config.system.build.toplevel' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/nixos/modules/system/activation/top-level.nix:280:5:
while evaluating 'foldr' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/lists.nix:52:20, called from /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/nixos/modules/system/activation/top-level.nix:130:12:
while evaluating 'fold'' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/lists.nix:55:15, called from /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/lists.nix:59:8:
while evaluating anonymous function at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/nixos/modules/system/activation/top-level.nix:123:50, called from undefined position:
while evaluating the attribute 'assertion' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/nixos/modules/config/users-groups.nix:621:9:
while evaluating the attribute 'hashedPassword' at undefined position:
while evaluating anonymous function at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:383:9:
while evaluating the option `users.users.root.hashedPassword':
while evaluating the attribute 'mergedValue' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:415:5:
while evaluating the attribute 'values' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:409:9:
while evaluating the attribute 'values' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:508:7:
while evaluating anonymous function at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:395:28, called from /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:395:17:
while evaluating definitions from `/nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/nixos/modules/config/users-groups.nix':
while evaluating 'dischargeProperties' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:467:25, called from /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:396:137:
while evaluating the attribute 'condition' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:552:14:
while evaluating the attribute 'condition' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:552:14:
while evaluating the attribute 'initialHashedPassword' at undefined position:
while evaluating anonymous function at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:383:9:
while evaluating the option `users.users.root.initialHashedPassword':
while evaluating the attribute 'mergedValue' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:415:5:
while evaluating the attribute 'values' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:409:9:
while evaluating the attribute 'values' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:508:7:
while evaluating anonymous function at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:395:28, called from /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:395:17:
while evaluating definitions from `/nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/nixos/modules/config/users-groups.nix':
while evaluating 'dischargeProperties' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:467:25, called from /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:396:137:
while evaluating 'dischargeProperties' at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:467:25, called from /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:469:7:
while evaluating anonymous function at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/nixos/modules/config/users-groups.nix:433:8, called from /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/lib/modules.nix:727:17:
while evaluating the attribute 'security.initialHashedPassword' at undefined position:
attribute 'initialHashedPassword' missing, at /nix/store/z1ng15c5dmnpmjdf5hlfl27vy0d7j74l-nixexprs.tar.xz/nixos/modules/config/users-groups.nix:433:16
```

After getting this error the first time, I added initialHashedPassword to all 2 of my users, as well as root, as follows:

```
users/raghav.nix

{config, pkgs, ... }:

{
  users.users.raghav = {
    uid             = 1000;
    group           = "users";
    extraGroups     = [ "docker" "wheel" "saac" "blockchain" ];
    createHome      = true;
    home            = "/home/raghav";
    useDefaultShell = true;
    openssh.authorizedKeys.keys = [ "[redacted]" ];
    initialHashedPassword = "[redacted]";
  };
}

users/builder.nix

{config, pkgs, ... }:

{
  users.users.builder = {
    uid             = 2000;
    group           = "users";
    createHome      = true;
    home            = "/home/builder";
    useDefaultShell = true;
    openssh.authorizedKeys.keys = [ "[redacted]" ];
    initialHashedPassword = "[redacted]";
  };

  users.users.root.initialHashedPassword = "[redacted]";
  nix.trustedUsers = [ "builder" ];
}
```
This fails with the same error.

Deploying with nixpkgs 20.03 works fine.

The error seems to originate from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/users-groups.nix#L433, specifically:

```
  imports = [
    (mkAliasOptionModule [ "users" "extraUsers" ] [ "users" "users" ])
    (mkAliasOptionModule [ "users" "extraGroups" ] [ "users" "groups" ])
    (mkChangedOptionModule
      [ "security" "initialRootPassword" ]
      [ "users" "users" "root" "initialHashedPassword" ]
      (cfg: if cfg.security.initialHashedPassword == "!"
            then null
            else cfg.security.initialHashedPassword))
  ];
```
I also tried adding `security.initialHashedPassword`, which naturally fails as that attribute doesn't exist.

It also fails with the same trace when using `nixos-unstable` instead of `nixpkgs-unstable`

**To Reproduce**
Steps to reproduce the behavior:
1. Attempt to deploy a machine (maybe nixops is required?) with the latest nixpkgs-unstable 

**Expected behavior**

The machine should deploy normally, even without `initialHashedPassword`, as it used to last week

**Screenshots**
N/A

**Additional context**
I suspect it might be linked to #91238 

**Notify maintainers**
@rnhmjoj - Tagging you as your PR was the last one to touch this area

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.03.1950.48723f48ab9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1950.48723f48ab9"`
 - channels(raghav): `"nixos-unstable-20.09pre234194.8d05772134f, nixpkgs-unstable-20.09pre233849.1d801806827"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

I'm using nixops release-1.7

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92910
