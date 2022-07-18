From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deno no longer working on darwin due to tinycc being broken
Date: Mon, 18 Jul 2022 17:20:03 +0000
Message-ID: <181982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181982
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Deno no longer working on darwin due to tinycc being broken.

### Steps To Reproduce
```
❯ nix run nixpkgs#deno
```
`error: Package ‘tcc-0.9.27+date=2022-01-11’ in /nix/store/4la4fc5wfn4p0784i12h0a046yqzln16-source/pkgs/development/compilers/tinycc/default.nix:65 is marked as broken, refusing to evaluate.
`

### Expected behavior
It works.

### Additional context
Looks like this happened with the move to Deno 1.23.4: https://github.com/NixOS/nixpkgs/commit/18348a5e4d1e4654f2bc7e6e5c9746ca56c1dd5e

Issue related to tinycc being broken: https://github.com/NixOS/nixpkgs/issues/100749

### Notify maintainers
deno: @06kellyjac
tinycc: @joachifm @AndersonTorres

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(xxyy): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181982
