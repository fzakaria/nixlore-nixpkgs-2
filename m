From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pulseaudio-hsphfpd: init at 2020-10-25
Date: Mon, 26 Oct 2020 19:55:19 +0000
Message-ID: <101787.patch.e9b3ca864302@nixpkgs.nixlore.dev>
In-Reply-To: <101787@nixpkgs.nixlore.dev>
References: <101787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101787/commits/e9b3ca86430246809766ae6ef099200bc6f90564
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pulseaudio/pali.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/servers/pulseaudio/pali.nix

diff --git a/pkgs/servers/pulseaudio/pali.nix b/pkgs/servers/pulseaudio/pali.nix
new file mode 100644
index 000000000000..de6e248a65b4
--- /dev/null
+++ b/pkgs/servers/pulseaudio/pali.nix
@@ -0,0 +1,17 @@
+{ stdenv, fetchFromGitLab
+, pulseaudioFull
+, libopenaptx }:
+
+(pulseaudioFull.override {
+  fromGit = true;
+}).overrideAttrs (oldAttrs: {
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "pali";
+    repo = "pulseaudio";
+    rev = "8dd863ac78c0c2d2eef48841dfb00b58b5f8aea7"; # hsphfpd, 2020-10-25
+    sha256 = "01r2wzwr23f8243165a4lqx2p33fw4vqp5fdpq3jf6jc7wkqnrpb";
+  };
+
+  buildInputs = (oldAttrs.buildInputs or []) ++ [ libopenaptx ];
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c645124d546..c04c51311e16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16904,6 +16904,8 @@ in
 
   hsphfpd = callPackage ../servers/pulseaudio/hsphfpd.nix { };
 
+  pulseaudio-hsphfpd = callPackage ../servers/pulseaudio/pali.nix { };
+
   pulseaudio = callPackage ../servers/pulseaudio {
     inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa;
   };
