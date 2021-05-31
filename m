From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <musfay@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qdl: init at 20210506
Date: Mon, 31 May 2021 12:21:13 +0000
Message-ID: <125078.patch.039aaa55ed41@nixpkgs.nixlore.dev>
In-Reply-To: <125078@nixpkgs.nixlore.dev>
References: <125078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125078/commits/039aaa55ed41275cee9a0421cd5baca44fd3dcec
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qdl/default.nix | 31 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/misc/qdl/default.nix

diff --git a/pkgs/tools/misc/qdl/default.nix b/pkgs/tools/misc/qdl/default.nix
new file mode 100644
index 000000000000..58ac6b52dcf2
--- /dev/null
+++ b/pkgs/tools/misc/qdl/default.nix
@@ -0,0 +1,31 @@
+{ lib 
+, stdenv 
+, fetchFromGitHub
+, libxml2
+, libudev
+}:
+
+stdenv.mkDerivation rec {
+  pname   = "qdl";
+  version = "20210506";
+  src = fetchFromGitHub {
+    owner  = "andersson";
+    repo   = "qdl";
+    rev    = "2021b303a81ca1bcf21b7f1f23674b5c8747646f";
+    sha256 = "0akrdca4jjdkfdya36vy1y5vzimrc4pp5jm24rmlw8hbqxvj72ri";
+  };
+
+  buildInputs = [ libxml2 libudev ];
+
+  installPhase = ''
+    install -Dm755 ./qdl $out/bin/qdl
+  '';
+
+  meta = with lib; {
+    homepage    = "https://github.com/andersson/qdl";
+    description = "A tool to flash images to Qualcomm devices.";
+    license     = licenses.bsd3;
+    maintainers = with maintainers; [ ];
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f46af73ea7c..d47721d22b05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30869,6 +30869,8 @@ in
 
   py-wmi-client = callPackage ../tools/networking/py-wmi-client { };
 
+  qdl = callPackage ../tools/misc/qdl { };
+
   rargs = callPackage ../tools/misc/rargs { };
 
   rauc = callPackage ../tools/misc/rauc { };
