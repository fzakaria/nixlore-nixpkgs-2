From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koboredux-free: migrate wrapper to by-name to clean up all-packages.nix
Date: Sun, 13 Dec 2026 20:28:42 +0000
Message-ID: <602003.patch.201350017685@nixpkgs.nixlore.dev>
In-Reply-To: <602003@nixpkgs.nixlore.dev>
References: <602003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602003/commits/2013500176853d0b4f6715a79688787a66280edd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboredux-free/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix            | 4 ----
 2 files changed, 7 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ko/koboredux-free/package.nix

diff --git a/pkgs/by-name/ko/koboredux-free/package.nix b/pkgs/by-name/ko/koboredux-free/package.nix
new file mode 100644
index 000000000000..4bee9d9817b9
--- /dev/null
+++ b/pkgs/by-name/ko/koboredux-free/package.nix
@@ -0,0 +1,7 @@
+{
+  koboredux,
+}:
+
+koboredux.override {
+  useProprietaryAssets = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 454825fca2da..a29304ccdcd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8870,10 +8870,6 @@ with pkgs;
     backend = "tensorrt";
   };
 
-  koboredux-free = callPackage ../by-name/ko/koboredux/package.nix {
-    useProprietaryAssets = false;
-  };
-
   ldmud-full = callPackage ../by-name/ld/ldmud/package.nix {
     ipv6Support = true;
     mccpSupport = true;
