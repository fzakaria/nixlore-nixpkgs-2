From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Forgetting about previous chroot mounts leads to obscure issues in systemd-nspawn containers
Date: Tue, 23 May 2023 22:17:38 +0000
Message-ID: <233692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233692
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documenting this here.
Ran into this while using systemd-nspawn after using a more standard chroot and it's mounts in the same directory. If you forget that sys is still mounted, it can lead to errors like the following, because the host sys is mounted over the virtualized sysem:

```
root@linux0:~# dhclient host0
cat: /sys/class/net/host0/ifindex: No such file or directory  
``

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233692
