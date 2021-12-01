From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Wed, 01 Dec 2021 14:35:03 +0000
Message-ID: <122420.c983701956@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-983701956
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update:

As requested during code review, I'm running the latest version of [my branch](https://gitlab.com/wwcohen/qemu/-/commits/9p-darwin) (so far just a reversion back to v2, minus the superfluous compatibility fallback) against the [9p test suite](https://wiki.qemu.org/Documentation/9p#Test_Cases):

```
$ export QTEST_QEMU_BINARY=x86_64-softmmu/qemu-system-x86_64
$ tests/qtest/qos-test -m slow
...
# starting QEMU: exec x86_64-softmmu/qemu-system-x86_64 -qtest unix:/tmp/qtest-46741.sock -qtest-log /dev/null -chardev socket,path=/tmp/qtest-46741.qmp,id=char0 -mon chardev=char0,mode=control -display none -machine none -accel qtest
1..94
# Start of x86_64 tests
# Start of pc tests
# Start of i440FX-pcihost tests
# Start of pci-bus-pc tests
# Start of pci-bus tests
# Start of AC97 tests
# Start of pci-device tests
# Start of pci-device-tests tests
# starting QEMU: exec x86_64-softmmu/qemu-system-x86_64 -qtest unix:/tmp/qtest-46741.sock -qtest-log /dev/null -chardev socket,path=/tmp/qtest-46741.qmp,id=char0 -mon chardev=char0,mode=control -display none -M pc  -device AC97,addr=04.0 -accel qtest
ok 1 /x86_64/pc/i440FX-pcihost/pci-bus-pc/pci-bus/AC97/pci-device/pci-device-tests/nop
...
ok 51 /x86_64/pc/i440FX-pcihost/pci-bus-pc/pci-bus/virtio-9p-pci/virtio-9p/virtio-9p-tests/synth/flush/ignored
# End of flush tests
# Start of readdir tests
Broken pipe
[1]    46741 abort      tests/qtest/qos-test -m slow
```

The first 50 or so tests pass but things start to break starting with "readdir". I'll keep working against the other code review (some inconsistencies in the patch's behavior versus what happens on Linux, which might clear up some of the failures), but if I get stuck on any cases I might need to draw upon some additional wisdom from you all.
