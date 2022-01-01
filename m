From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] systemd: use old Meson
Date: Sat, 01 Jan 2022 16:32:36 +0000
Message-ID: <153082.patch.9f621a1684ac@nixpkgs.nixlore.dev>
In-Reply-To: <153082@nixpkgs.nixlore.dev>
References: <153082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153082/commits/9f621a1684ac3fb1c9580ada738b65b24dfeea3b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd fails to build with new Meson. According to Ofborg logs at

https://gist.github.com/GrahamcOfBorg/d1304f0fc0ed308713303361273522a7

```
meson.build:3:0: ERROR: Unknown options: "cryptsetup, kill-path"
```
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 865a807d1ca6..7d3a12742b98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22943,6 +22943,8 @@ with pkgs;
   sysstat = callPackage ../os-specific/linux/sysstat { };
 
   systemd = callPackage ../os-specific/linux/systemd {
+    # TODO: get rid of this old meson
+    meson = meson_0_57;
     # break some cyclic dependencies
     util-linux = util-linuxMinimal;
     # provide a super minimal gnupg used for systemd-machined
