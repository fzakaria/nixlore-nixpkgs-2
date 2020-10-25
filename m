From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring a 16 character long bridge interface name is accepted but the generated systemd netdev unit fails
Date: Sun, 25 Oct 2020 01:17:16 +0000
Message-ID: <101273.c716078237@nixpkgs.nixlore.dev>
In-Reply-To: <101273@nixpkgs.nixlore.dev>
References: <101273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101273#issuecomment-716078237
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we should probably be stricter with the device names. Those are fixed to IFNAMSIZ (16) and require a zero byte at the end. So linux permits at most 15 characters for device names and that is likely why systemd is refusing this.

After a quick look a this we should add a `maxStringLength` function to `nixos/modules/system/boot/systemd-lib.nix` like so:
```nix
{ # …
maxStringLength = num: s: stringLength s <= num;
# …
assertMaxStringLength = name: max: group: attr: optional (attr ? ${name} && ! maxStringLength max attr.${name})
     "Error on systemd ${group} field `${name}` maximum permitted string length of ${toString max} exceeded with value `${attr.${name}}.";

```
and then add it in `nixos/modules/system/boot/systemd-lib.nix` for `Link`, `Netdev` and probably `Network` each on the `Name` field.
