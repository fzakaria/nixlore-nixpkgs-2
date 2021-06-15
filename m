From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: DN42 root certificate
Date: Tue, 15 Jun 2021 15:05:09 +0000
Message-ID: <117530.c861577827@nixpkgs.nixlore.dev>
In-Reply-To: <117530@nixpkgs.nixlore.dev>
References: <117530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117530#issuecomment-861577827
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to submit the following patch, if it doesn't get through, I'll just add the necessary content to my own nixos-configs repo, but I would really like to integrate it into the AUR repo to avoid a fragmentation of repos ("concerns") dealing with that.
```patch
From a786949a3505d73d3a770e7e5fd30985e706be93 Mon Sep 17 00:00:00 2001
From: Alain Zscheile <zseri.devel@ytrizja.de>
Date: Tue, 15 Jun 2021 16:44:05 +0200
Subject: [PATCH] add a flake.nix file to ease integration with NixOS

suggested here: https://github.com/NixOS/nixpkgs/issues/117530#issuecomment-860937335

this is easier than providing a package in nixpkgs and keeping that up-to-date
and avoids duplicate book-keeping of certificate revisons.
---
 flake.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)
 create mode 100644 flake.nix

diff --git a/flake.nix b/flake.nix
new file mode 100644
index 0000000..9b9ea24
--- /dev/null
+++ b/flake.nix
@@ -0,0 +1,12 @@
+{
+  description = "dn42 root certificates for *.dn42 and 172.22.0.0/15";
+  outputs = { self }: {
+    nixosModule = { config, lib, ... }: {
+      options.security.pki.dn42.enable =
+        lib.mkEnableOption "dn42 root certificates";
+
+      security.pki.certificateFiles =
+        lib.mkIf config.options.security.pki.dn42.enable [ ./dn42.crt ];
+    };
+  };
+}
-- 
2.26.3
```
