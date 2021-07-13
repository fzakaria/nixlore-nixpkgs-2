From: "Lucas Ransan" <lucas@ransan.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librw: init at unstable-2021-08-19
Date: Tue, 13 Jul 2021 11:27:28 +0000
Message-ID: <130089.patch.894098bb213c@nixpkgs.nixlore.dev>
In-Reply-To: <130089@nixpkgs.nixlore.dev>
References: <130089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130089/commits/894098bb213c2bf6ff0ef5599f27db144d44ee5f
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librw/default.nix | 43 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/libraries/librw/default.nix

diff --git a/pkgs/development/libraries/librw/default.nix b/pkgs/development/libraries/librw/default.nix
new file mode 100644
index 000000000000..d9735db84ce0
--- /dev/null
+++ b/pkgs/development/libraries/librw/default.nix
@@ -0,0 +1,43 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, glfw
+, cmake
+, withTools ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "librw";
+  version = "unstable-2021-08-19";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "aap";
+    rev = "5501c4fdc7425ff926be59369a13593bb6c81b54";
+    sha256 = "z3hQ0PAlwfPfgM5oFwX8rMVc/IKLTo2fgFw1/nSH87I=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    glfw
+  ];
+
+  cmakeFlags = [
+    "-DLIBRW_PLATFORM=GL3"
+    "-DLIBRW_GL3_GFXLIB=GLFW"
+    "-DLIBRW_INSTALL=ON"
+    "-DLIBRW_EXAMPLES=OFF"
+    "-DLIBRW_TOOLS=${if withTools then "ON" else "OFF"}"
+  ];
+
+  meta = with lib; {
+    description = "A re-implementation of the RenderWare Graphics engine";
+    homepage = "https://github.com/aap/librw";
+    license = licenses.mit;
+    maintainers = with maintainers; [ luc65r ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c637e5d75caf..b0f9f5f7eec6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14482,6 +14482,8 @@ with pkgs;
 
   ran = callPackage ../servers/http/ran { };
 
+  librw = callPackage ../development/libraries/librw { };
+
   retry = callPackage ../tools/system/retry { };
 
   rizin = pkgs.callPackage ../development/tools/analysis/rizin { };
