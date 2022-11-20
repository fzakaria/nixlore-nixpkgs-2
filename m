From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hosts: force adding hostname to ::1 causes issues with dnsmasq
Date: Sun, 20 Nov 2022 22:02:14 +0000
Message-ID: <202097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202097
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/b68a6a27adb452879ab66c0eaac0c133e32823b2/nixos/modules/config/networking.nix#L174-L189

Here, adding the hostname to ::1 causes dnsmasq to respond to queries for the hostname with ::1:

```
$ host foobar
foobar.local.lan has address 192.168.1.1 # router running nixos
foobar.local.lan has address ::1 # it shouldn't do this
```
@kira-bruneau can you take a look please?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202097
