From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add options to configure idmapd.conf
Date: Thu, 10 Sep 2020 01:08:04 +0000
Message-ID: <97616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97616
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you want root access to an NFS share secured with Kerberos, you need to modify the default idmapd.conf . Currently, I override the idmapd.conf source, because NixOS has no options to modify idmapd.conf :

```
environment.etc."idmapd.conf".source = let
  nfsStateDir = "/var/lib/nfs";
  rpcMountpoint = "${nfsStateDir}/rpc_pipefs";
in lib.mkForce (pkgs.writeText "idmapd.conf" ''
  [General]
  Pipefs-Directory = ${rpcMountpoint}
  ${lib.optionalString (config.networking.domain != null)
    "Domain = ${config.networking.domain}"}

  [Mapping]
  Nobody-User = nobody
  Nobody-Group = nogroup

  [Translation]
  GSS-Methods = static,nsswitch

  [Static]
  root/hostname.domain.com@REALM.COM = root
'');
```

The text is mostly copied from the default NixOS idmapd.conf . The only changes are

```
-  Method = nsswitch
+  GSS-Methods = static,nsswitch
+
+  [Static]
+  root/hostname.domain.com@REALM.COM = root
```

This solution is brittle, and requires manual intervention if the default idmapd.conf ever changes. I'm not sure exactly what the NixOS options should look like, but there should be mechanisms to modify idmapd.conf in NixOS.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62, NixOS, 20.03.2882.51d115ac89d (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2882.51d115ac89d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97616
