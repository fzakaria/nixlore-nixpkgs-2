From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firejail generating invalid script when Fish is in use
Date: Wed, 16 Feb 2022 23:19:03 +0000
Message-ID: <160389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160389
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When wrapping a binary using firejail, using a custom profile, the resulting generated script isn't correct.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable Firejail
2. 
```
    programs.firejail.wrappedBinaries = {
      Discord = {
         executable = "${pkgs.discord}/bin/discord";
          profile = ./discord.profile;
      };
    };
```
3. The resulting script that's generated is 
```
#! /nix/store/bm7jr70d9ghn5cczb3q0w90apsm05p54-bash-5.1-p8/bin/bash -e
exec /run/wrappers/bin/firejail '--profile=/nix/store/jcv5yi3vb2mhf5bkfbjn1hgr0q80w71n-source/packages/discord.profile' -- /nix/store/dpmpdgz9wmlzjq0rw8l69m8n7g8vpr1l-discord-0.0.16/bin/discord "$@"
```

Running it produces the output of 

```
Reading profile /nix/store/jcv5yi3vb2mhf5bkfbjn1hgr0q80w71n-source/packages/discord.profile
Parent pid 366654, child pid 366655
Child process initialized in 8.79 ms
fish: Unknown command: --
fish: 
--
^
```
(I am indeed using fish as my default interpreter)

### Expected behavior

Discord should open, with the restrictions I have placed upon it.

### Additional context
I wrote my own script that does the same thing without the `--` and it works perfectly.
You can see it  [here.](https://github.com/Krutonium/My_Unified_NixOS_Config/blob/835419d58a34ca0b996dccbb46f53a3d64daebb1/packages/discord.nix)

### Notify maintainers
@7c6f434c 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.3-zen1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"nixos-21.11.335288.3ddd960a3b5, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160389
