From: "xpe" <xpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neo4j: does not start because JAVA_HOME not set
Date: Tue, 13 Jul 2021 15:36:37 +0000
Message-ID: <130106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130106
X-GitHub-Login: xpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Neo4j does not start because it cannot locate a Java Runtime.

**To Reproduce**

On my system, I installed with:
* `nix-env -iQ nixpkgs.jdk11`
* `nix-env -iQ nixpkgs.neo4j`

Then, running `neo4j version` shows: "The operation couldn’t be completed. Unable to locate a Java Runtime."

**Expected behavior**

Neo4j should start.

**Additional context**

Note that  `cat $HOME/.nix-profile/bin/neo4j` shows
```
#! /nix/store/pcjan45rssdn01cxx3sjg70avjg6c3ni-bash-4.4-p23/bin/bash -e
export PATH='/nix/store/ibssm80x933r060h8ms5g3fa2jv8j6vi-zulu8.54.0.21-ca-jdk-8.0.292/bin:/nix/store/7nharq38bpckrj87nbgqbi3na82jp721-which-2.21/bin:/nix/store/8kpxw5na07ggdl2bs8kiwysif7120r6g-gawk-5.1.0/bin'${PATH:+':'}$PATH
export JAVA_HOME=''
exec "/nix/store/lrsrks8z0snvvbxqcb6avsvrqg001w01-neo4j-3.5.14/share/neo4j/bin/neo4j"  "$@"
```
Note the line that sets `JAVA_HOME` to `''`.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
- system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(xpe): `"nixpkgs-21.11pre294471.51bb9f3e9ab"`
 - nixpkgs: `/Users/xpe/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: neo4j
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130106
