From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duf: init at 0.1.0
Date: Mon, 21 Sep 2020 20:49:37 +0000
Message-ID: <98424.patch.67bd9e0c8d76@nixpkgs.nixlore.dev>
In-Reply-To: <98424@nixpkgs.nixlore.dev>
References: <98424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98424/commits/67bd9e0c8d76a1f2bb128042a696e7cdb2a73b67
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/duf/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/filesystems/duf/default.nix

diff --git a/pkgs/tools/filesystems/duf/default.nix b/pkgs/tools/filesystems/duf/default.nix
new file mode 100644
index 000000000000..dc9edf2cddba
--- /dev/null
+++ b/pkgs/tools/filesystems/duf/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "duf";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "muesli";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1akziaa5wjszflyylvnw284pz1aqngl40civzfabjz94pvyjkp76";
+  };
+
+  vendorSha256 = "1aj7rxlylgvxdnnfnfzh20v2jvs8falvjjishxd8rdk1jgfpipl8";
+
+  meta = with lib; {
+    description = "df like graphical disk usage/free utility";
+    homepage = "https://github.com/muesli/duf";
+    license = licenses.mit;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5c01c310b0a..355100393b03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3251,6 +3251,8 @@ in
 
   duc = callPackage ../tools/misc/duc { };
 
+  duf = callPackage ../tools/filesystems/duf { };
+
   duff = callPackage ../tools/filesystems/duff { };
 
   dumptorrent = callPackage ../tools/misc/dumptorrent { };
