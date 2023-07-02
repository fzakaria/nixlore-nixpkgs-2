From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-networkd dhcpV6.SendOption type assertion looks incorrect
Date: Sun, 02 Jul 2023 14:26:58 +0000
Message-ID: <241115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241115
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[Here](https://github.com/NixOS/nixpkgs/blob/6da98d286230bdf8ca7503b962bdaab7bae591c7/nixos/modules/system/boot/networkd.nix#L819) the `dhcpV6.SendOption` is asserted to be in 1..65536. This was introduced in https://github.com/NixOS/nixpkgs/commit/53033aaf5a2620c8adaf6e66ef9afc1d567132c2. Although the same option exists for `dhcpV4`, there appears to be no such assertion.

From [systemd docs](https://www.freedesktop.org/software/systemd/man/systemd.network.html#SendOption=):

> Section `[DHCPv6]`
> `SendOption=`
> As in the `[DHCPv4]` section, however because DHCPv6 uses 16-bit fields to store option numbers, the option number is an integer in the range 1…65536.

> Section `[DHCPv4]`
> `SendOption=`
> Send an arbitrary raw option in the DHCPv4 request. Takes a DHCP option number, data type and data separated with a colon ("option:type:value"). The option number must be an integer in the range 1…254. The type takes one of "uint8", "uint16", "uint32", "ipv4address", or "string". Special characters in the data string may be escaped using [C-style escapes](https://en.wikipedia.org/wiki/Escape_sequences_in_C#Table_of_escape_sequences). This setting can be specified multiple times. If an empty string is specified, then all options specified earlier are cleared. Defaults to unset.

### Steps To Reproduce
```
dhcpV6Config = {
  SendOption = "16:string:arbitrary_string";
};
```
### Expected behavior

- Being able to set `dhcpV6.SendOption` with an actual value (including possibly C-escaped strings) and not just the option number.
- Being able to set `dhcpV6.SendOption` multiple times.

### Screenshots

If applicable, add screenshots to help explain your problem.

### Additional context

`systemd-networkd` is unable to set an arbitrary enterprise id for DHCP option 16 (vendor class information) as it hardcodes the enterprise id.

- [PR that added `VendorClass=`](https://github.com/systemd/systemd/pull/15490/files)
- [Current implementation](https://github.com/systemd/systemd/blob/da890466433279d2a6714e3571fc8d7dc4369e4d/src/libsystemd-network/dhcp6-option.c#L442)

This above specifically is probably a `systemd` issue as it should be overridable, but the issue here is more general and may not relate to `VendorClass=` specifically.

Use case: one wants to use a Linux machine in place of an ISP provided router, in which case some option fields need to be arbitrarily spoofed. This is why `SendOption` exists: to be able to set and send raw information.

Another possibility would be to have an `extraConfig = ''` for `dhcpV6`.

### Notify maintainers

### Metadata

Irrelevant: observed by looking at the repo.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241115
