From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd DHCP cannot be used if not also using global `networking.useDHCP`
Date: Sun, 12 Feb 2023 02:37:47 +0000
Message-ID: <215908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215908
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

To use dhcp in the initramfs it currently is necessary to enable `networking.useDHCP`. Unfortunately, this tight coupling is not always preferable:
- It makes sense to configure interfaces explicitly with `networking.useDHCP = false` to avoid having automatic DHCP on anything else that might be plugged in
- But automatic DHCP just for the initrd makes sense to allow unlocking an encrypted root partition

Currently the initrd and system config are coupled together via the aforementioned option, which unnecessarily complicates setting up an initrd to use dhcp, or requires enabling `networking.useDHCP`. It would be great if these two options could coexist.

### Expected behavior

There should exist some configuration that allows using the (already available) initrd dhcp script
without imposing additional requirements on the actual system.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215908
