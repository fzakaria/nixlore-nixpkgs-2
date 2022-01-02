From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 20.09 and onwards broke systemd predictable network interface naming
Date: Sun, 02 Jan 2022 00:29:02 +0000
Message-ID: <153134.c1003641748@nixpkgs.nixlore.dev>
In-Reply-To: <153134@nixpkgs.nixlore.dev>
References: <153134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153134#issuecomment-1003641748
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate a bit further on my specific problem with my Hetzner NixOps machine:

My machine has 2 network interfaces, a 1G (not in use) and a 10G (in use) one.

Nixops Hetzner integration generated into its nixops sqlite database this udev rule:

```
"extraRules": "ACTION==\"add\", SUBSYSTEM==\"net\", ATTR{address}==\"6c:b3:11:08:77:cc\", NAME=\"eth0\"\n"}, ...
```

as well as:

```
{"networking": ... "interfaces": {"eth0": {"ipv4": {"addresses": [...]
```

Because `networking.interfaces.eth0` is defined, that quite-empty `40-eth0.link` is generated (by [this line](https://github.com/NixOS/nixpkgs/commit/822918df4cec0ee14a657efb86a08bf7f457e647#diff-344943ac406571508ecc8d0311e237519c34548ffaf4eba83a15758a1ced65a4R66)):

```
[Match]
OriginalName=eth0

[Link]  
```

---

Now, what's supposed to happen, and what worked in 20.03, is that

1. systemd would rename the 1G interface `eth0 -> enp6s0`
2. The nixops-hetzner-generated udev rule would rename the 10G interface `eth1` -> `eth0` based on the MAC address

But because of `[Link]` being empty, the rename (1) does not happen, so (2) fails with:

```
systemd-udevd[605]: eth1: Failed to rename network interface 3 from 'eth1' to 'eth0': File exists
```

---

Side note, I did notice that the [20.09 changelog](https://nixos.org/manual/nixos/stable/release-notes.html#sec-release-20.09-notable-changes) introduced by that commit says:

> The scripted networking system now uses `.link` files in `/etc/systemd/`network to configure mac address and link MTU, instead of the sometimes buggy network-link-* units, which have been removed. Bringing the interface up has been moved to the beginning of the network-addresses-* unit. Note this doesn't require systemd-networkd - it's udev that parses .link files. *Extra care needs to be taken in the presence of [legacy udev rules](https://wiki.debian.org/NetworkInterfaceNames#THE_.22PERSISTENT_NAMES.22_SCHEME) to rename interfaces*, as MAC Address and MTU defined in these options can only match on the original link name. In such cases, you most likely want to create a 10-*.link file through systemd.network.links and set both name and MAC Address / MTU there. 

I guess

> Extra care needs to be taken in the presence of legacy udev rules to rename interfaces

Is somewhat relevant.

However, I don't think that the changelog gives any hint at the problem in the issue description: It doesn't mention that it would disable persistent renaming at all, which is why I suspect that this was an accident, and is a bug.

---

As another aside (cc @aszlig):

* Nixops-hetzner renaming an interface to `eth0` is evidently a bad idea. When somebody plugs in another card, that name can be taken. It should rename it to a name that Linux and Systemd will not create, like `internet0`, so that there can be no such conflict.
* systemd docs have the same opinion in: https://www.freedesktop.org/software/systemd/man/systemd.link.html#Name=
 ".
  > Note that specifying a name that the kernel might use for another interface (for example `"eth0"`) is dangerous because the name assignment done by udev will race with the assignment done by the kernel, and only one interface may use the name. Depending on the order of operations, either udev or the kernel will win, making the naming unpredictable. It is best to use some different prefix, for example `"internal0"/"external0"` or `"lan0"/"lan1"/"lan3"`.

That part may need to be addressed in nixops-hetzner, perhaps as a combination of:

* Switching from the generated udev `extraRules` for renaming to a `.link` file
* Not using names `eth0` as the target names as suggested.
