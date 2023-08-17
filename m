From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buzz: init at 1.6.0
Date: Thu, 17 Aug 2023 03:07:26 +0000
Message-ID: <249666.patch.ad5972eab182@nixpkgs.nixlore.dev>
In-Reply-To: <249666@nixpkgs.nixlore.dev>
References: <249666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249666/commits/ad5972eab182a7d261a3e546543b9c4001fd49bb
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/buzz/default.nix   | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/buzz/default.nix

diff --git a/pkgs/applications/networking/mailreaders/buzz/default.nix b/pkgs/applications/networking/mailreaders/buzz/default.nix
new file mode 100644
index 000000000000..25ce35e5a79f
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/buzz/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, cairo
+, glib
+, gtk3
+, openssl
+, pango
+, testers
+, buzz
+}:
+
+rustPlatform.buildRustPackage rec{
+  pname = "buzz";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "jonhoo";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-k3tAZ88ppG9eas2LPLN/RiTCAoQ1FxoVtZFiAbaj8+o=";
+  };
+
+  cargoHash = "sha256-zGRS4XuDGDsuvc/JIzVqROkvuEtIoJn3XPdWZwNUM9s=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    cairo
+    glib
+    gtk3
+    openssl
+    pango
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = buzz;
+  };
+
+  meta = with lib; {
+    description = "A simple system tray application for notifying about unseen e-mail";
+    homepage = "https://github.com/jonhoo/buzz";
+    license = with licenses; [ asl20 mit ];
+    maintainers = with maintainers; [ aaronjheng ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 259afb8a52cd..3f04c3d79f83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20599,6 +20599,8 @@ with pkgs;
 
   bulletml = callPackage ../development/libraries/bulletml { };
 
+  buzz = callPackage ../applications/networking/mailreaders/buzz { };
+
   bwidget = callPackage ../development/libraries/bwidget { };
 
   bzrtp = callPackage ../development/libraries/bzrtp { };
