From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbreset: init at unstable-2018-09-21
Date: Wed, 05 Oct 2022 07:15:53 +0000
Message-ID: <194549.patch.eb609dd2e97a@nixpkgs.nixlore.dev>
In-Reply-To: <194549@nixpkgs.nixlore.dev>
References: <194549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194549/commits/eb609dd2e97a8ecaa64de69934659ecaf7a12468
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/usbreset/default.nix | 30 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/os-specific/linux/usbreset/default.nix

diff --git a/pkgs/os-specific/linux/usbreset/default.nix b/pkgs/os-specific/linux/usbreset/default.nix
new file mode 100644
index 000000000000..17a549609619
--- /dev/null
+++ b/pkgs/os-specific/linux/usbreset/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, lib, ... }:
+stdenv.mkDerivation rec {
+  pname = "usbreset";
+  version = "unstable-2018-09-21";
+
+  src = fetchFromGitHub {
+    owner = "jkulesza";
+    repo = pname;
+    rev = "7cad37246bdb116d92be05f458605b72cd8a70c7";
+    sha256 = "sha256:04hihfs8nrf53zi6kbbzfwp2aiqjddjrrq5fic2v3s4q1kx7wq16";
+  };
+
+  buildPhase = ''
+    cc usbreset.c -o usbreset
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp usbreset $out/bin/usbreset
+    chmod +x $out/bin/usbreset
+  '';
+
+  meta = {
+    description = "Linux USB Device Reset Application";
+    homepage = "https://github.com/jkulesza/usbreset";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ cheriimoya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d629a1966cc..3c5a3e22db94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25446,6 +25446,8 @@ with pkgs;
   usbrelay = callPackage ../os-specific/linux/usbrelay { };
   usbrelayd = callPackage ../os-specific/linux/usbrelay/daemon.nix { };
 
+  usbreset = callPackage ../os-specific/linux/usbreset { };
+
   usbtop = callPackage ../os-specific/linux/usbtop { };
 
   usbutils = callPackage ../os-specific/linux/usbutils { };
