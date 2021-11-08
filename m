From: "MrRacoon" <MrRacoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken link `getty.target.wants/autovt@tty1.service` breaks terraform
Date: Mon, 08 Nov 2021 21:53:49 +0000
Message-ID: <145119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145119
X-GitHub-Login: MrRacoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using terraform/scalr for deployments, and a recent change somewhere (I think in scalr) started looking at 
`/etc/systemd/system/getty.target.wants/autovt@tty1.service` 

This symlink seems broken, as there is no `../autovt@tty1.service` file in the parent directory, where it points. From what I've gathered in my research around systemd, this is okay:
https://stackoverflow.com/a/57616016

However, for some reason, this breaks running remote-terraform-workspaces, from being locally run.

`Error from Terraform` 
```
Failed to upload configuration files: Failed to get symbolic link destination for "/nix/store/j47ia454a6h64wy863pvahca5l2qaqch-system-units/getty.target.wants/autovt@tty1.service": lstat /nix/store/j47ia454a6h64wy863pvahca5l2qaqch-system-units/autovt@tty1.service: no such file or directory
```

Line in Nixpkgs that creates the symlink:
https://github.com/NixOS/nixpkgs/blob/dfad31d753eccdd592850adf2599d132236b63cf/nixos/modules/system/boot/systemd-lib.nix#L229

I'm wondering if there is a better place to point the link? potentially `/dev/null`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145119
