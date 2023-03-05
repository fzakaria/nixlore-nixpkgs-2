From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: 252.5 -> 253
Date: Sun, 05 Mar 2023 03:28:30 +0000
Message-ID: <216826.c1454978175@nixpkgs.nixlore.dev>
In-Reply-To: <216826@nixpkgs.nixlore.dev>
References: <216826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216826#issuecomment-1454978175
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, the `/tmp` mount point is required in the initrd cpio archive now it seems (since https://github.com/systemd/systemd/pull/25723 I gather).

I've ~fixed~ hacked around the issue with this change:
```
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index cf76704577f..ff148266225 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -358,6 +358,7 @@ in {
       };
 
       contents = {
+        "/tmp/.dummy".text = "";
         "/init".source = "${cfg.package}/lib/systemd/systemd";
         "/etc/systemd/system".source = stage1Units;
 
```
… since I didn't know how to create a directory in the initrd. My VM boots now.
