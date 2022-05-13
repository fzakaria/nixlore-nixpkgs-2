From: "Emile" <git@emile.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goatcounter: init at 2.3.3
Date: Fri, 13 May 2022 21:58:28 +0000
Message-ID: <172930.patch.2d8951d64f89@nixpkgs.nixlore.dev>
In-Reply-To: <172930@nixpkgs.nixlore.dev>
References: <172930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172930/commits/2d8951d64f893ece8faa7116ba484f01cbbc01ab
X-GitHub-Login: HanEmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/goatcounter/default.nix | 35 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/goatcounter/default.nix

diff --git a/pkgs/tools/misc/goatcounter/default.nix b/pkgs/tools/misc/goatcounter/default.nix
new file mode 100644
index 000000000000..931d6a844525
--- /dev/null
+++ b/pkgs/tools/misc/goatcounter/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "goatcounter";
+  version = "2.3.3";
+
+  src = fetchFromGitHub {
+    owner = "arp242";
+    repo = pname;
+    rev = "${version}";
+    sha256 = "sha256-SFfHjBpVc1x0USl/zBmMpm/3tlzGjvVSpTww6jQCTBM=";
+  };
+
+  vendorSha256 = "sha256-CnbDxvhs3qA6qbibezJ3H9fgPQh0GHbSHMcMF5OiXMg=";
+
+  modRoot = ".";
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Easy web analytics. No tracking of personal data.";
+    longDescription = ''
+        GoatCounter is an open source web analytics platform available as a hosted
+        service (free for non-commercial use) or self-hosted app. It aims to offer easy
+        to use and meaningful privacy-friendly web analytics as an alternative to
+        Google Analytics or Matomo.
+    '';
+    homepage = "https://github.com/arp242/goatcounter";
+    license = licenses.eupl12;
+    maintainers = with maintainers; [ hanemile ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff0b603190ee..77d036b0bea9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5743,6 +5743,8 @@ with pkgs;
   # rename to upower-notify?
   go-upower-notify = callPackage ../tools/misc/upower-notify { };
 
+  goatcounter = callPackage ../tools/misc/goatcounter { };
+
   goattracker = callPackage ../applications/audio/goattracker { };
 
   goattracker-stereo = callPackage ../applications/audio/goattracker {
