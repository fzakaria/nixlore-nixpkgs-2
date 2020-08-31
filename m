From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx + systemd confinement broken recently
Date: Mon, 31 Aug 2020 14:45:49 +0000
Message-ID: <96840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96840
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Evaluating my system stopped working since the last channel update (Jul 17), because systemd confinement can no longer evaluate package list with de3780b937d2984f9b5e20d191f23be4f857b3aa ("nixos/nginx: move configuration testing script into reload command")

Evaluating it in the repl yields the following:
```
nix-repl> config.systemd.services.nginx.confinement.packages
[ «error: The option value `systemd.services.nginx.confinement.packages.[definition 1-entry 1]' in `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/security/systemd-confinement.nix' is not of type `string or package'.» "/nix/store/571jywninsmn87akpzlwcp69nwwyccnx-nginx-1.16.1/bin/nginx -c '/nix/store/xps2d9q3438rjhj279zin6zfcd3paayp-nginx.conf' -p '/var/spool/nginx'" «derivation /nix/store/04qlr05g3866a1kp80aawx320br617cn-nginx-1.16.1.drv» «derivation /nix/store/5yrk2mqbxj5n1hxmkjl67rdvhbjk1lq7-coreutils-8.31.drv» ]
```


**To Reproduce**
Steps to reproduce the behavior:

http://cgit.notk.org/asmadeus/nixos-config.git/tree/profiles/nginx.nix?id=201ce97c31d0678f3c3235ecd294f03c73e23212 gives most of the config required to have the breakage but...

1. `git clone http://git.notk.org/asmadeus/nixos-config.git`
2. `cd nixos-config; git checkout 201ce97c31d0678f3c3235ecd294f03c73e23212; ln -s machines/jormungand/configuration.nix .`
3. `nix repl ./nixos.nix`
4. evaluate `config.systemd.services.nginx.confinement.packages`

**Expected behavior**
evaluates to something

**Additional informations**
I was able to work around the issue by forcing the value, e.g.
```
systemd.services.nginx.confinement.packages = lib.mkForce [ config.services.nginx.package pkgs.coreutils ];
```

So the problem is purely in the way the package list is built that doesn't parse properly complex commands? or intermediate variables I'm not sure... The machine I'm testing this on is way too slow to test comfortably, I'll play around later this week if required.


**Notify maintainers**
@aszlig (and I guess @flokli as this concerns nginx)

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.45, NixOS, 20.03.2593.aaa66d8d887 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2862.925ae0dee63"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
(not sure how that works, please adjust if required)
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - config.systemd.services.nginx.confinement.packages
# a list of nixos modules affected by the problem
module:
 - services.nginx
 - systemd.services.nginx.confinement
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96840
