From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rclone Flake Not Installing
Date: Fri, 18 Mar 2022 13:28:11 +0000
Message-ID: <164711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164711
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
rclone is refusing to install as a flake because /nix/store/s6njw6nph096z7qplqq5gpzkfqy91lz3-rclone-1.57.0-man does not exist

I believe this is an issue with line 21 of `pkgs/applications/networking/sync/rclone` which states `outputs = [ "out" "man" ];`. This could be confusing the nix flakes. I tested this on other programs which have the `outputs = [ "out" "man" ];` line such as medusa and ghostscript and got the same error, which I have not seen on any other packages.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set channel to nixpkgs unstable
2. run `nix profile install nixpkgs#rclone`
3. rclone does not install due to `error: opening directory '/nix/store/s6njw6nph096z7qplqq5gpzkfqy91lz3-rclone-1.57.0-man': No such file or directory`

### Expected behavior
Rclone installs

### Notify maintainers
@SuperSandro2000
@marsam
@danielfullmer

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.11-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220311_d532269`
 - channels(root): `"nixos"`
 - channels(fedx): `"nixpkgs"`
 - nixpkgs: `/home/fedx/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164711
