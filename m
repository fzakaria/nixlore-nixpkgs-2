From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "A stop job is running for container" on host shut down
Date: Mon, 18 Jan 2021 03:59:17 +0000
Message-ID: <109695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109695
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

So, I seem to be seeing an issue that more or less exactly matches the description of #6212 on nixos today.

I have a number of containers hosting websites, and none of them are shut down gracefully when I shut the host down. I must wait for the 90-second systemd timeout, and see them forcibly shut down. The mysql database in one container doesn't seem to enjoy this.

If I shut down a container manually, via `nixos-container stop containerName`, it works flawlessly. But somehow this is not triggered when I shut down the host.

**To Reproduce**

There are details, but the meat and potatoes is that I have some containers defined in my `configuration.nix`, and then try to reboot my host with `reboot`.

**Additional context**

My containers reside on ZFS filesystems? That's all I can think of.

**Notify maintainers**

@adisbladis
@zowoq
@saschagrunert

**Metadata**
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.19, NixOS, 21.03.git.b3616bd9640M (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/nix/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109695
