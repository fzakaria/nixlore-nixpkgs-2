From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreswan: add patch for CVE-2023-30570
Date: Thu, 18 May 2023 09:06:20 +0000
Message-ID: <232580.patch.b4033d6b1ddf@nixpkgs.nixlore.dev>
In-Reply-To: <232580@nixpkgs.nixlore.dev>
References: <232580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232580/commits/b4033d6b1ddfbf6161a69ed29ce00b3bf6e1b047
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/libreswan/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/libreswan/default.nix b/pkgs/tools/networking/libreswan/default.nix
index ed7d7a90b51d..6fdb95d149a6 100644
--- a/pkgs/tools/networking/libreswan/default.nix
+++ b/pkgs/tools/networking/libreswan/default.nix
@@ -59,6 +59,11 @@ stdenv.mkDerivation rec {
       url = "https://libreswan.org/security/CVE-2023-23009/CVE-2023-23009-libreswan-4.4-4.9.patch";
       sha256 = "sha256-HJyp7y7ROfMVg5/e/JyOHlXTyVkw0dAVmNHwTAqlFmQ=";
     })
+    (fetchpatch {
+      name = "CVE-2023-30570.patch";
+      url = "https://libreswan.org/security/CVE-2023-30570/CVE-2023-30570-libreswan-4.x.patch";
+      sha256 = "sha256-/GeD1REob9cNwAJm7twxC4hhfT+nXq5m3lG82Ztl/5w=";
+    })
   ];
 
   strictDeps = true;
