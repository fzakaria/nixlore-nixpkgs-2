From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ouroboros: init at 0.19.3
Date: Sun, 12 Feb 2023 19:28:13 +0000
Message-ID: <216044.patch.f32b9cd87b12@nixpkgs.nixlore.dev>
In-Reply-To: <216044@nixpkgs.nixlore.dev>
References: <216044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216044/commits/f32b9cd87b121290eb691852fc80d490e8b2b5ee
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ouroboros/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/networking/ouroboros/default.nix

diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
new file mode 100644
index 000000000000..bcd111885188
--- /dev/null
+++ b/pkgs/applications/networking/ouroboros/default.nix
@@ -0,0 +1,44 @@
+{ stdenv
+, lib
+
+, cmake
+, dnsutils
+, fetchgit
+, fuse
+, libgcrypt
+, pkgconfig
+, protobuf
+, protobufc
+, systemd
+}:
+stdenv.mkDerivation rec {
+  pname = "ouroboros";
+  version = "0.19.3";
+  src = fetchgit {
+    url = "git://ouroboros.rocks/${pname}";
+    rev = version;
+    hash = "sha256-DYkQHmfAOxoCA6AqIunHgx7SbeRxpwlPT7ztRzLgv10=";
+  };
+  buildInputs = [
+    cmake
+    dnsutils
+    fuse
+    libgcrypt
+    pkgconfig
+    protobuf
+    protobufc
+    systemd
+  ];
+  cmakeFlags = [ "-DSYSTEMD_UNITDIR=${placeholder "out"}/etc/systemd/system" ];
+  meta = {
+    description = "A future network prototype descended from RINA";
+    homepage = https://ouroboros.rocks/;
+    license = with lib.licenses; [
+      lgpl21 # library
+      gpl2 # daemons
+      bsd3 # tools
+    ];
+    maintainers = with lib.maintainers; [ twey ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c61ee6febd6..5c3ce93d023b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5344,6 +5344,8 @@ with pkgs;
 
   osv-scanner = callPackage ../tools/security/osv-scanner {};
 
+  ouroboros = callPackage ../applications/networking/ouroboros { };
+
   pastel = callPackage ../applications/misc/pastel {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
