From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux_ck: fix all-packages.nix
Date: Thu, 01 Jul 2021 16:18:19 +0000
Message-ID: <128897.patch.a8a70f584e81@nixpkgs.nixlore.dev>
In-Reply-To: <128897@nixpkgs.nixlore.dev>
References: <128897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128897/commits/a8a70f584e812c598e4007ae90e945cce30dadd1
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28bcdaecd64a..157b1f2b9fc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21182,6 +21182,9 @@ in
   # XanMod kernel
   linuxPackages_xanmod = recurseIntoAttrs (linuxPackagesFor pkgs.linux_xanmod);
 
+  # ck-kernel
+  linuxPackages_ck = recurseIntoAttrs (linuxPackagesFor pkgs.linux_ck);
+
   # A function to build a manually-configured kernel
   linuxManualConfig = makeOverridable (callPackage ../os-specific/linux/kernel/manual-config.nix {});
 
