From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.hostFiles not working
Date: Sat, 27 Nov 2021 12:10:28 +0000
Message-ID: <147589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147589
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In my config I have `networking.hostFiles=[ ./mvn.hosts ];` and when building it gives me the following error:
```
nix log /nix/store/xsg1gi465km5l6zv0z32m8q8m137q818-hosts.drv
cat: /nix/store/1dmmrmi6yncn4j2ymmqziag8fflq8jiw-source/mvn.hosts: No such file or directory
```

However if I replace it with `networking.extraHosts = builtins.readFile ./mvn.hosts;` it builds without errors.

Even weirder, If I do `cat /nix/store/1dmmrmi6yncn4j2ymmqziag8fflq8jiw-source/mvn.hosts` it works without problems.

### Expected behavior
The configuration builds normally


### Notify maintainers
@Infinisil 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - nixpkgs: `/nix/store/8gnhm8ws354wzqd1mkapra14qk7bnc40-source`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
 - networking.hostFiles
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147589
