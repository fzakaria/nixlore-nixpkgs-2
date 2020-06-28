From: =?utf-8?q?Roberto_Abdelkader_Mart=C3=ADnez_P=C3=A9rez?= <robertomartinezp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdl-dump: init at unstable-2020-02-05
Date: Sun, 28 Jun 2020 09:43:17 +0000
Message-ID: <91714.patch.fd2c8f40e359@nixpkgs.nixlore.dev>
In-Reply-To: <91714@nixpkgs.nixlore.dev>
References: <91714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91714/commits/fd2c8f40e359c9ccfcd677291157c1fe84159cae
X-GitHub-Login: nilp0inter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/hdl-dump/default.nix | 28 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/filesystems/hdl-dump/default.nix

diff --git a/pkgs/tools/filesystems/hdl-dump/default.nix b/pkgs/tools/filesystems/hdl-dump/default.nix
new file mode 100644
index 000000000000..2d543e222226
--- /dev/null
+++ b/pkgs/tools/filesystems/hdl-dump/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  version = "unstable-2020-02-05";
+  pname = "hdl-dump";
+
+  src = fetchFromGitHub {
+    owner = "AKuHAK";
+    repo  = "hdl-dump";
+    rev = "b0d74679eaeb404cdfd5c43ec8fd18d9e2bbb038";
+    sha256 = "1k6m4px14cr0i8f4fpk4f1wp0sk4isbnbhib1vl7r4yg7564y1j1";
+  };
+
+  makeFlags = [ "DEBUG=no" ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp hdl_dump $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A tool to install Playstation 2 games";
+    homepage = "https://github.com/AKuHAK/hdl-dump";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.nilp0inter ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f225920cd488..071a732bc9c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4175,6 +4175,8 @@ in
     javac = jdk;
   };
 
+  hdl-dump = callPackage ../tools/filesystems/hdl-dump { };
+
   hecate = callPackage ../applications/editors/hecate { };
 
   heaptrack = libsForQt5.callPackage ../development/tools/profiling/heaptrack {};
