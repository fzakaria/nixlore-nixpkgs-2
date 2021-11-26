From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSH in initrd is broken because extra-utils.out/bin is linked to /bin/bin/ instead of /bin
Date: Fri, 26 Nov 2021 17:18:51 +0000
Message-ID: <147513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147513
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

initrd openssh script tries to execute `/bin/sshd` though `/bin` in initrd contains just one symlink, `/bin/bin` which points to `extra-utils.out`.

UPD: seems like it happens only in case I define custom `boot.initrd.extraFiles`:

```
boot.initrd = {
      extraFiles."/bin/busybox".source = pkgs.busybox;
      extraFiles."/bin/ip".source = pkgs.iproute2;
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147513
