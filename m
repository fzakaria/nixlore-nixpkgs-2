From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installer: Increase memory allocated to the VM
Date: Mon, 01 Feb 2021 16:54:42 +0000
Message-ID: <111495.c771000024@nixpkgs.nixlore.dev>
In-Reply-To: <111495@nixpkgs.nixlore.dev>
References: <111495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111495#issuecomment-771000024
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat If I make it so qemu’s stderr doesn’t disappear into the ether:

```diff
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -748,7 +748,6 @@ class Machine:
             self.script,
             stdin=subprocess.DEVNULL,
             stdout=subprocess.PIPE,
-            stderr=subprocess.STDOUT,
             shell=True,
             cwd=self.state_dir,
             env=environment,
```

I see this error from the i686 test:

```
machine # [  450.464576] reboot: Power down
(4.72 seconds)
(5.25 seconds)
deleting VM state directory /tmp/vm-state-boot-after-install
if you want to keep the VM state, pass --keep-vm-state
boot-after-install: starting vm
qemu-system-i386: -enable-kvm: unsupported machine type
Use -machine help to list supported machines
```

The `-enable-kvm` actually comes from two places.

1. In the `qemu-kvm` wrapper:

   https://github.com/NixOS/nixpkgs/blob/5ff6700bb824a6d824fa021550a5596f6c3f64e7/nixos/lib/test-driver/test-driver.py#L253-L255

   https://github.com/NixOS/nixpkgs/blob/5ff6700bb824a6d824fa021550a5596f6c3f64e7/pkgs/applications/virtualization/qemu/default.nix#L159-L166

   (Note that i386 is indeed the “host platform” here since we’re overriding `system`.)

2. In the test:

   https://github.com/NixOS/nixpkgs/blob/5ff6700bb824a6d824fa021550a5596f6c3f64e7/nixos/tests/installer.nix#L76-L82

   introduced by 059845b11dee568f84c6d10423896109bd31a3cb (it was previously only for `aarch64-linux`).

But the i686 test is not channel-blocking, so we should deal with it separately.
