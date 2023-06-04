From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing `tail`/`head`/`awk` when calling `mount.bcachefs`
Date: Sun, 04 Jun 2023 03:48:57 +0000
Message-ID: <235877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235877
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I was thinking of trying bcachefs out, but I hit an issue with .mount.bcachefs.sh-wrapped (via mount -t bcachefs).

When I run it I get `awk: command not found` `tail: command not found` and then it says `uuid MYUUID not found`.

I see the script in the upstream repo, but I didn't see the script referred to in the nix files there so I assume it's maintained separately... but if that's wrong I'd be glad to bring it up there.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `mount -t bcachefs MYUUID /some/dir`

### Expected behavior
The fs should mount.

### Notify maintainers
@davidak 
@Madouura 

### Metadata
Sorry, I'm running in a qemu VM and don't have a good way to copy/paste atm, this is paraphrasing

```console
system x86_64-linux
host os Linux 6.3, NixOS, 23.11 Tapir, 23.11pre490780.95be94370d0
multi-user yes
sandbox yes
version nix-env Nix 2.13.3
nixpkgs /nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235877
