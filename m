From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cronie: init at 1.5.5
Date: Wed, 16 Dec 2020 01:13:03 +0000
Message-ID: <106991.patch.a314ad728c12@nixpkgs.nixlore.dev>
In-Reply-To: <106991@nixpkgs.nixlore.dev>
References: <106991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106991/commits/a314ad728c1242a90b4e2423444210987dbd353a
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/cronie/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/tools/system/cronie/default.nix

diff --git a/pkgs/tools/system/cronie/default.nix b/pkgs/tools/system/cronie/default.nix
new file mode 100644
index 000000000000..7ebd65a4c3dd
--- /dev/null
+++ b/pkgs/tools/system/cronie/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "cronie";
+  version = "1.5.5";
+
+  src = fetchurl {
+    url = "https://github.com/cronie-crond/cronie/releases/download/cronie-${version}/cronie-${version}.tar.gz";
+    sha256 = "1b0ffbjxmpf0yyfrympfc2qidzsmk55p8m0q50il6m750nawfd5y";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Daemon that runs specified programs at scheduled times and related tools";
+    homepage = "https://github.com/cronie-crond/cronie";
+    license = with licenses; [ mit /* and */ bsd3 /* and */ isc /* and */ gpl2Plus ];
+    platforms = platforms.unix;
+    maintainers = [ maintainers.marsam ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0c412e5c9bd..e493574f2f70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3196,6 +3196,8 @@ in
 
   cron = callPackage ../tools/system/cron { };
 
+  cronie = callPackage ../tools/system/cronie { };
+
   snooze = callPackage ../tools/system/snooze { };
 
   cudaPackages = recurseIntoAttrs (callPackage ../development/compilers/cudatoolkit {});
