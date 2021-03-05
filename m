From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable Xen PVH in Kernel
Date: Fri, 05 Mar 2021 12:06:46 +0000
Message-ID: <115182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115182
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To optimize NixOS for running a bit tidier as a Xen guest, it would be nice to activate PVH.

Something like this should be enabled in the kernel config:

```
CONFIG_HYPERVISOR_GUEST=y
CONFIG_PARAVIRT=y
CONFIG_PARAVIRT_GUEST=y
CONFIG_PARAVIRT_SPINLOCKS=y
CONFIG_XEN=y
CONFIG_XEN_PVHVM=y
CONFIG_XEN_PVHVM_SMP=y
CONFIG_XEN_PVH=y
```

See https://wiki.xenproject.org/wiki/Linux_PVH

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115182
