From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Wed, 01 Dec 2021 20:02:22 +0000
Message-ID: <122420.c984008915@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-984008915
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, the first test that fails is:
```
tests/qtest/qos-test -p /x86_64/pc/i440FX-pcihost/pci-bus-pc/pci-bus/virtio-9p-pci/virtio-9p/virtio-9p-tests/synth/readdir/basic
```

synth_readdir calls synth_get_dentry, which calls synth_direntry, which is modified by the patch [here](https://gitlab.com/wwcohen/qemu/-/blob/9p-darwin/hw/9pfs/9p-synth.c#L226), which Christian [correctly suggested](https://lists.gnu.org/archive/html/qemu-devel/2021-11/msg04944.html) wouldn't work. Given that d_off isn't really a thing in darwin, @mroi do you have an idea of what to explore next? We may not be noticing this in nix's use case, but for QEMU it's important that synth be fully functional to pass all the tests before they accept the patch.
