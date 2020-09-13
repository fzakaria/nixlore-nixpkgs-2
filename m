From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mixing versions of openiscsi daemon and clients for the daemon results in the clients hanging (and otherwise broken behaviour)
Date: Sun, 13 Sep 2020 00:21:13 +0000
Message-ID: <97875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97875
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure who to blame here?
Version your protocols kids.
In the interest of maybe helping someone with similar shootfooting in the future:

I started a shell with `nix-shell -I nixpkgs=channel:nixos-unstable -p openiscsi -v` for `iscsid`
```
$ iscsid -v
iscsid version 2.1.2
```
`nix-shell -p openiscsi` for `iscsiadm`. (somewhere around 19.09 maybe)
```
$ iscsiadm -V
iscsiadm version 2.0-877
```

Doing something like `sudo iscsid -f -c /nix/store/rkwcqjwrzl5wmw8dk9xf2xsgrmlpm0zw-open-iscsi-2.1.2/etc/iscsi/iscsid.conf -i /nix/store/rkwcqjwrzl5wmw8dk9xf2xsgrmlpm0zw-open-iscsi-2.1.2/etc/iscsi/initiatorname.iscsi` results in the daemon chugging along happily;
```
iscsid: Could not read data from db. Using default and currently negotiated values
iscsid: connection1:0 is operational after recovery (1 attempts)
```
The client behaves oddly in general, sometimes getting stuck polling - per someone looking at my straces, the server closes the socket.

It might be worth nudging upstream about this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97875
