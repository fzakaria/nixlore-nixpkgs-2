From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hasura-cli: `hasura metadata apply` fails due to plugin issues
Date: Sat, 20 Feb 2021 07:43:13 +0000
Message-ID: <113756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113756
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`hasura metadata apply` fails with the `hasura-cli` package:
```
[nix-shell:~/dev/cuddlefish/hasura]$ hasura metadata apply
FATA[0001] failed to apply metadata: cannot apply metadata on the database: cannot build actions from metadata: cannot fetch plugin manfiest cli-ext: plugin version is not available
```
on 9816b99e71c3504b0b4c1f8b2e004148460029d4 (current master).

I have included more logs and information in a GH Discussion on the hasura/graphql-engine project: https://github.com/hasura/graphql-engine/discussions/6573. However, I'm starting to realize that this is an issue with our packaging of hasura-cli and how it handles plugins.

Oddly enough, installing plugins directly does not seem problematic:
```
[nix-shell:~/dev/cuddlefish/hasura]$ hasura plugins install cli-ext
INFO "can't install, plugin is already installed"  name=cli-ext
```
although that may be a red-herring. Even after installing the `cli-ext` plugin manually, I'm still seeing the same error with `hasura metadata apply`.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p hasura-cli`
2. Run `hasura metadata apply` on a running hasura instance.

**Expected behavior**
The cli to function as expected.

**Screenshots**
n/a

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@offline 

**Metadata**
```
[skainswo@ip-172-31-5-175:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.74, NixOS, 20.09.1632.a6a3a368dda (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(skainswo): `"home-manager-20.09, nixpkgs-unstable-21.05pre270157.be864bbd676"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: hasura-cli
# a list of nixos modules affected by the problem
module: hasura-cli
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113756
