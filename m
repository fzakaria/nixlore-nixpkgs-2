From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cassandra jvm.options have invalid defaults
Date: Mon, 21 Mar 2022 21:29:36 +0000
Message-ID: <165175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165175
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `conf/jvm.options` that get installed with the cassandra nixpkgs have values which are invalid.

It contains:
```
# Per-thread stack size.
-Xss256k
```
Which is too small.

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p cassandra`
2. `cassandra -f`

Output:
```
The stack size specified is too small, Specify at least 384k
Error: Could not create the Java Virtual Machine.
Error: A fatal exception has occurred. Program will exit.
```
### Expected behavior

All the defaults should be sufficient to start cassandra.

### Screenshots

### Additional context

For some options you can set `JVM_OPTS` but anything which is specified in `jvm.options` will override that as they get appended to that variable.

You can also specify `CASSANDRA_CONF` which is a bit annoying as you'll need to copy most of the files (although probably required to run anything realistic anyway).

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[nix-shell:~/src/goodcover/core/temp]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(root): `"nixpkgs"`
 - channels(jason): `"darwin, home-manager, steinybot"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165175
