From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 20.09 and onwards broke systemd predictable network interface naming
Date: Sun, 02 Jan 2022 00:17:06 +0000
Message-ID: <153134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153134
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that this change

https://github.com/NixOS/nixpkgs/commit/822918df4cec0ee14a657efb86a08bf7f457e647#diff-344943ac406571508ecc8d0311e237519c34548ffaf4eba83a15758a1ced65a4R57

> nixos/scripted-networking: use udev to configure link MACAddress and MTUBytes

accidentally broke systemd's [PredictableNetworkInterfaceNames](https://www.freedesktop.org/wiki/Software/systemd/PredictableNetworkInterfaceNames/).

For example, for my Nixops Hetzner machine, on 20.03, the default interface `eth0` got renamed to `enp6s0`, but on 21.11 it stays `eth0`, making it lose Internet on the upgrade.

---

I noticed this because my Hetzner server lost Internet during the upgrade and I spent > 16 hours figuring out why.

`diff`ing the output of `udevadm info -e` between 20.03 and 21.11, I found:

```diff
-E: ID_NET_LINK_FILE=/nix/store/vzbkzyw5x3ilqj6wg0q8l5gzcli5pn5f-systemd-243.7/lib/systemd/network/99-default.link
+E: ID_NET_LINK_FILE=/etc/systemd/network/40-eth0.link
```

On 20.03 that default file `/nix/store/abc123...-systemd-243.7/lib/systemd/network/99-default.link` contained:

```ini
[Match]
OriginalName=*

[Link]
NamePolicy=keep kernel database onboard slot path
MACAddressPolicy=persistent
```

This just says to do the usual systemd name policy finding as linked above.

But on 20.09 and onwards, `/etc/systemd/network/40-eth0.link` contains:

```ini
[Match]
OriginalName=eth0

[Link]  
```

The `[Link]` section is empty; that is probably the reason why there is none of the expected `systemd.log_level=debug` output like [this](https://github.com/systemd/systemd/blob/f6278558da0304ec6b646bb172ce4688c7f162a5/src/udev/net/link-config.c#L507), and why no renaming is happening.

Reading https://www.freedesktop.org/software/systemd/man/systemd.link.html, I am not even sure if it's allowed for `[Link]` to be empty; the systemd docs don't seem to specify what happens in that case.

As an aside, running what's suggested in section **Example 3. Debugging `NamePolicy=` assignments on 21.11 produces:

```
Parsed configuration file /nix/store/q0881awy50g4srnnwasci37y2jk5sf99-systemd-249.5/lib/systemd/network/99-default.link
Parsed configuration file /etc/systemd/network/40-eth0.link
Created link configuration context.
ID_NET_DRIVER=igb
eth0: Failed to query name_assign_type: Invalid argument
eth0: Config file /etc/systemd/network/40-eth0.link is applied
eth0: Failed to get ACTION= property: No such file or directory
eth0: Could not apply link configuration, ignoring: No such file or directory
ID_NET_LINK_FILE=/etc/systemd/network/40-eth0.link
```

**I am wondering:**

Shouldn't the generated `40-eth0.link` from that commit contain as default contents systemd's default values, namely:

```
NamePolicy=keep kernel database onboard slot path
MACAddressPolicy=persistent
```

Or was that intentionally not put in?

CC @flokli as author of the original commit
CC @aszlig because you might be interested in this

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153134
