From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: vmnet networking needs elevated permissions on darwin
Date: Sat, 04 Sep 2021 18:41:41 +0000
Message-ID: <121903.c913020139@nixpkgs.nixlore.dev>
In-Reply-To: <121903@nixpkgs.nixlore.dev>
References: <121903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121903#issuecomment-913020139
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mstone (caveat: most of this is from the top of my head, I looked into this a couple of months ago, hit the entitlement issue for networking, and now my memory of it is a bit hazy)

IIRC there's com.apple.security.hypervisor and com.apple.vm.networking, although I seem to recall another entitlement but I can't find it.

QEMU by default uses slirp, which is entirely userland and virtual at the TCP/UDP level, where the qemu process is the one opening sockets. If you want real networking (ICMP, multicast, WOL, and other non-TCP ingress to the VM from the host or network...) you need to use something like tuntaposx.

But since kexts don't work in most cases now (at least not without jumping through hoops that include disabling SIP through a couple of reboots to recovery) tun/tap is now largely unavailable (and due to slowly die out) so one has to go through the macos facilities to create similar interfaces for the VMs with the new first-party API. If one wants to achieve that some entitlements are needed.

Without the first one I think hvf won't be available on arm even when compiled, and it also provides the ability to create a (virtio?) NAT or host-only interface (that's where my memory fails me about the unfindable entitlement I seem to recall having seen). The second one is to be able to create a similar bridged interface to the LAN, and apparently to obtain it it needs approval from Apple and an updated dev cert with the good bits flipped to be issued.

At some point during 5.x or 6.0 there was a set of patches proposed to add support for these macos facilities. Without the proper entitlements that would not work. I'm not sure if that was merged for 6.1 though but even then that will come at some point.

https://developer.apple.com/documentation/bundleresources/entitlements/com_apple_security_hypervisor

https://developer.apple.com/documentation/bundleresources/entitlements/com_apple_vm_networking
