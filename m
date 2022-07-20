From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Waydroid Can Break NixOS Including all Previus Generations.
Date: Wed, 20 Jul 2022 22:49:54 +0000
Message-ID: <182279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182279
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I was attempting to fix an issue on my laptop where Waydroid was not booting, but as Waydroid was re-downloading the LineageOS image, I suddenly find myself in a Systemd panic screen. I attempt to reboot into a previous generation, but every generation gets me the same panic screen. After looking through journalctl logs, the only error I can find that would cause a full panic is this: `Failed to mount /var/lib/waydroid/rootfs/vendor.` Sorry I can't be more descriptive, this happened incredibly sudden.

### Steps To Reproduce
Steps to reproduce the behavior (I don't know how repeatable this bug is because I have taken these steps with no issue in the past):
1. Install Waydroid
2. Run `sudo rm -rf ~/.local/share/waydroid /var/lib/waydroid`
3. Run `sudo waydroid init -f`

### Expected behavior
Waydroid image downloads normaly.

### Notify maintainers
@CajuM

### Metadata
(Note, this may not accurate because I am running this in Systemd emergency mode)
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
system: "x86_64-linux", multi-user? no, version: nix-env (Nix) 2.10.3, channels(root): "nixos, nixpkgs", channels(fedx): "nixpkgs", nixpkgs: /root/.nix-defexpr/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182279
