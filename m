From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nitter: many profiles fail to load with "Invalid unicode byte sequence"
Date: Thu, 21 Apr 2022 04:32:15 +0000
Message-ID: <169525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169525
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Many profile pages fail to load with some kind of routing error.  The page title is "Jester route exception" and the page contents are:
```
An error has occured in one of your routes.

Detail: nre.nim:508 matchImpl
asyncfutures.nim:389 read
asyncfutures.nim:389 read
asyncfutures.nim:389 read
asyncfutures.nim:389 read
asyncfutures.nim:389 read
asyncfutures.nim:389 read
Invalid unicode byte sequence
```
### Steps To Reproduce

Load /jesawyer, as in https://nitter.net/jesawyer.

### Screenshots
https://user-images.githubusercontent.com/5225653/164371996-00c0f12c-ee77-43e0-8b50-6ef6635f58aa.png

### Additional context

I am fairly sure this is new with https://github.com/NixOS/nixpkgs/commit/6f29f4d3261b147b7cec6ad5bfdd91ed7be9e5ce.  When I rollback to a version after the previous update but before that one, the problem goes away.

I'm not sure that it's a problem upstream as none of the shared instances I check experience it.

### Notify maintainers

@erdnaxe @schnusch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337100.7b38b03d76a, nixos-unstable-22.05pre369988.1ffba9f2f68"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169525
