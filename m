From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lossless-cut: Init at version 3.23.7
Date: Sat, 27 Jun 2020 18:47:57 +0000
Message-ID: <91683.patch.7307130a46a7@nixpkgs.nixlore.dev>
In-Reply-To: <91683@nixpkgs.nixlore.dev>
References: <91683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91683/commits/7307130a46a7bd98f058fefc28cfc48bbec4ea19
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create a simple default.nix that make use of mkYarnPackage.
Create `yarn.nix` using `yarn2nix`.
Add entry lossless-cut to `all-packages.nix`.

Takes 50 minutes to build on my slow usb-stick-based NixOS system.
Closure size: 1,614,691,296 bytes, where
$out/libexec/lossless-cut/node_modules occupies 686,152,094 bytes.

Problem: $out/bin is empty.
TODO: Add something to the `installPhase`.
---
 .../video/lossless-cut/default.nix            | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/video/lossless-cut/default.nix

diff --git a/pkgs/applications/video/lossless-cut/default.nix b/pkgs/applications/video/lossless-cut/default.nix
new file mode 100644
index 000000000000..da839a77ce5b
--- /dev/null
+++ b/pkgs/applications/video/lossless-cut/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchFromGitHub, mkYarnPackage }:
+
+mkYarnPackage rec {
+  name = "lossless-cut";
+  version = "3.23.7";
+
+  src = fetchFromGitHub {
+    owner = "mifi";
+    repo = name;
+    rev = "v${version}";
+    sha256 = "14vfmidj0m11vd1asghmcxwj102c468n6wb4swagnjzrxqh22xa3";
+  };
+
+  meta = with stdenv.lib; {
+    description = "The swiss army knife of lossless video/audio editing";
+    license = licenses.mit;
+    homepage = "https://mifi.no/losslesscut";
+    maintainers = with maintainers; [ ShamrockLee ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ba74b4ae62f..e7b45c974f1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21107,6 +21107,8 @@ in
 
   looking-glass-client = callPackage ../applications/virtualization/looking-glass-client { };
 
+  lossless-cut = callPackage ../applications/video/lossless-cut { };
+
   ltc-tools = callPackage ../applications/audio/ltc-tools { };
 
   lumail = callPackage ../applications/networking/mailreaders/lumail {
