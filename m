From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backscrub: init at 0.3.0 (WIP)
Date: Mon, 01 Nov 2021 12:01:31 +0000
Message-ID: <144105.patch.c1b0bb0c5325@nixpkgs.nixlore.dev>
In-Reply-To: <144105@nixpkgs.nixlore.dev>
References: <144105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144105/commits/c1b0bb0c53250dbfdfa112f86508f74c57e48d34
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/backscrub/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/video/backscrub/default.nix

diff --git a/pkgs/applications/video/backscrub/default.nix b/pkgs/applications/video/backscrub/default.nix
new file mode 100644
index 000000000000..588b47dbd7bc
--- /dev/null
+++ b/pkgs/applications/video/backscrub/default.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, opencv
+, cmake
+, tensorflow-lite
+, flatbuffers
+, abseil-cpp
+}:
+stdenv.mkDerivation rec{
+  pname = "backscrub";
+  version = "0.3.0";
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "floe";
+    rev = "v${version}";
+    sha256 = "sha256-ad5arFE8JdouWvrjCwYPO34X+sDixwGfQnEUA2FUV2s=";
+    fetchSubmodules = true;
+  };
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ opencv tensorflow-lite ];
+  # dontConfigure = true;
+
+  postPatch =
+    ''
+      # mkdir -p tensorflow/tensorflow
+      # cp -a ${tensorflow-lite.src}/* tensorflow
+      pushd tensorflow
+      ${lib.strings.concatMapStringsSep "\n" (patch:"patch -p1 < ${patch}") tensorflow-lite.patches}
+      ${tensorflow-lite.postPatch}
+      ${tensorflow-lite.preBuild}
+      popd
+    '';
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85a4be3fbeb8..17684af777ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1319,6 +1319,8 @@ with pkgs;
 
   automirror = callPackage ../tools/misc/automirror { };
 
+  backscrub= callPackage ../applications/video/backscrub {};
+
   barman = python3Packages.callPackage ../tools/misc/barman { };
 
   base16-universal-manager = callPackage ../applications/misc/base16-universal-manager { };
