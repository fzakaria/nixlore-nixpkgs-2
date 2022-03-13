From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `swapDevices` with `randomEncryption` enabled don't work if `device` contains `:` character
Date: Sun, 13 Mar 2022 21:44:22 +0000
Message-ID: <157269.c1066188026@nixpkgs.nixlore.dev>
In-Reply-To: <157269@nixpkgs.nixlore.dev>
References: <157269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157269#issuecomment-1066188026
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for devices identified by PCI address (openstack based clouds):

> could reproduce on current nixpkgs master

```
error: store path 'vssk89wfn38af4pvnn4fg4cmdh2i07av-unit-script-mkfs-dev-disk-by--x2dpath-pci--x2d0000:02:02.0-start' contains illegal character ':' 
```

UPD: I have duct-taped my problem with following patch:

```patch
diff --git nixos/modules/tasks/filesystems.nix nixos/modules/tasks/filesystems.nix
index f3da6771197..ebf3f64817b 100644
--- nixos/modules/tasks/filesystems.nix
+++ nixos/modules/tasks/filesystems.nix
@@ -302,7 +302,7 @@ in
             mountPoint' = "${escapeSystemdPath fs.mountPoint}.mount";
             device'  = escapeSystemdPath fs.device;
             device'' = "${device'}.device";
-          in nameValuePair "mkfs-${device'}"
+          in nameValuePair "mkfs-${replaceChars [":"] ["-"] device'}"
           { description = "Initialisation of Filesystem ${fs.device}";
             wantedBy = [ mountPoint' ];
             before = [ mountPoint' "systemd-fsck@${device'}.service" ];
```

First thought was: why can't we patch `escapeSystemdPath` to escape colons? Answer: no, we can't because it follows the semantics of [systemd-escape](https://www.freedesktop.org/software/systemd/man/systemd-escape.html) which is not escaping colons. This will break matching between auto-generated (by systemd) units (like `.device`).
I don't see a good solution for this. But... why should Nix deny colons in paths?
