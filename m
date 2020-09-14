From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] chromium-extensions.decentraleyes: init at 2.0.14
Date: Mon, 14 Sep 2020 22:51:08 +0000
Message-ID: <98014.patch.31a0f7be66aa@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014/commits/31a0f7be66aa51bc36a0669014df3482c21a4c57
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/chromium-extensions/default.nix     |  2 ++
 .../extensions/decentraleyes/default.nix      | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/misc/chromium-extensions/extensions/decentraleyes/default.nix

diff --git a/pkgs/misc/chromium-extensions/default.nix b/pkgs/misc/chromium-extensions/default.nix
index f3831465dbd6..d0be2d07ccda 100644
--- a/pkgs/misc/chromium-extensions/default.nix
+++ b/pkgs/misc/chromium-extensions/default.nix
@@ -2,6 +2,8 @@
 let
   inherit (import ./build-chromium-extension.nix { inherit stdenv pkgs; }) buildChromiumExtension;
 in {
+  decentraleyes = pkgs.callPackage ./extensions/decentraleyes { inherit buildChromiumExtension; };
+
   https-everywhere = pkgs.callPackage ./extensions/https-everywhere { inherit buildChromiumExtension; };
 
   ublock = pkgs.callPackage ./extensions/ublock { inherit buildChromiumExtension; };
diff --git a/pkgs/misc/chromium-extensions/extensions/decentraleyes/default.nix b/pkgs/misc/chromium-extensions/extensions/decentraleyes/default.nix
new file mode 100644
index 000000000000..b707c4700f6b
--- /dev/null
+++ b/pkgs/misc/chromium-extensions/extensions/decentraleyes/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, pkgs, buildChromiumExtension }:
+with stdenv.lib;
+buildChromiumExtension rec {
+  pname = "decentraleyes";
+  version = "2.0.14";
+
+  src = pkgs.fetchgit {
+    url = "https://git.synz.io/Synzvato/decentraleyes.git";
+    rev = "v${version}";
+    sha256 = "01bmhhj3yhfy8jad0qrdkjdqipr2vsxzwnx73w6p9kv9vrg8m2pi";
+  };
+
+  meta = {
+    description = "Protects you against tracking through \"free\", centralized, content delivery";
+    homepage = "https://decentraleyes.org/";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ ryneeverett ];
+  };
+}
