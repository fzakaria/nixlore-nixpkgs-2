From: "milogert" <milogert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix build fails with logrotate config check error
Date: Fri, 08 Jul 2022 15:22:03 +0000
Message-ID: <180734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180734
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am currently unable to build my system (flakes) because of a logrotate config check error.

Let me know if you need any other information beyond what I provided below!

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix build ".#nixosConfigurations.mySystemName.config.system.build.toplevel"`
2. See failures. There are two that seem to alternate.

### Expected behavior
The system should be built as expected.

### Screenshots
First failure:
https://user-images.githubusercontent.com/5378535/178021119-74b43135-ac02-46ec-9aca-3158f3e018b1.png

Second failure:
https://user-images.githubusercontent.com/5378535/178021155-c055bf8a-1dc3-4501-aec3-57c815e1ba17.png

### Additional context
- Currently I am on https://github.com/NixOS/nixpkgs/tree/2770cc0b1e8faa0e20eb2c6aea64c256a706d4f2
- I haven't made any changes surrounding logrotate and systemd
- I tried setting `services.logrotate.checkConfig = false` but that didn't seem to do anything
- I have tried removing the two offending files (`/tmp/logrotate.conf` and `/var/lib/logrotate.status`) but they seem to come back and the errors occur again.

### Notify maintainers

@viric @martinetd

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
milo in 🌐 hog in .dotfiles on  master [$!+⇡]
✖ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/r117jrgb4nlfspk212gla8z5zgx45s22-nix-info
copying path '/nix/store/r117jrgb4nlfspk212gla8z5zgx45s22-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180734
