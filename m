From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.trivial.toHexString should only accept integers.
Date: Wed, 09 Nov 2022 14:05:20 +0000
Message-ID: <200384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200384
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I encountered this when trying to convert floats to Hexadecimal with lib.strings.toHexString.
For example:
```sh
nix-repl> lib.toHexString (255.0)
error: attribute '15.937500' missing

       at /nix/store/9lqfkdbzfb019hw3b08r000xljjvvc84-nixos/nixos/lib/trivial.nix:485:11:

          484|         else
          485|           {
             |           ^
          486|             "10" = "A";
```
is a really weird error message and should just be caught with a small
``` nix
if buildins.isInt i then 
   ... 
else abort "toHexString only accepts integers"
```
 or something similar

### Steps To Reproduce
- try it out in `nix repl`

### Expected behavior
Understandable error messages

### Notify maintainers

@basvandijk

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.3-zen2, NixOS, 22.11 (Raccoon), 22.11pre423979.3bacde6273b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(qz): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200384
