From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] austin: init at 3.4.1
Date: Mon, 31 Oct 2022 18:38:02 +0000
Message-ID: <198825.patch.ba0e8d7c632e@nixpkgs.nixlore.dev>
In-Reply-To: <198825@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825/commits/ba0e8d7c632e4d1aaa949a3c903d7dde08da9558
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/profiling/austin/default.nix        | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/tools/profiling/austin/default.nix

diff --git a/pkgs/development/tools/profiling/austin/default.nix b/pkgs/development/tools/profiling/austin/default.nix
new file mode 100644
index 000000000000..32a9181f8c35
--- /dev/null
+++ b/pkgs/development/tools/profiling/austin/default.nix
@@ -0,0 +1,60 @@
+{ stdenv, lib, fetchFromGitHub, fetchpatch, testers
+, autoreconfHook, libbfd, libiberty, libunwind, zlib
+, austin  # For testVersion
+}:
+
+stdenv.mkDerivation rec {
+  pname = "austin";
+  version = "3.4.1";
+
+  src = fetchFromGitHub {
+    owner = "p403n1x87";
+    repo = "austin";
+    rev = "v${version}";
+    hash = "sha256-R/LxGHapPjaaTbJh6/CxT49WvX3zg7u+mATQGZCEXtk=";
+  };
+
+  patches = [
+    # https://github.com/P403n1x87/austin/issues/152
+    (fetchpatch {
+      url = "https://github.com/P403n1x87/austin/commit/1e26986ecd8981460af5b9bd6526d6560f9c16a0.patch";
+      hash = "sha256-c+r1iLMXkPU3Mzn8qyZv0EDnTbrxZQrWGdRkebNTN/4=";
+    })
+  ];
+
+  postPatch = ''
+    # Allow linking with dynamic libraries. Replace "-l:libfoo.a" -> "-lfoo".
+    sed -ri 's/-l:lib([^.]*).a/-l\1/g' configure.ac
+  '';
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  buildInputs = [
+    libbfd
+    libiberty
+    libunwind
+    zlib
+  ];
+
+  # TODO: run test suite in checkPhase. This requires currently unavailable
+  # dependencies, and has some slightly annoying circular dependencies
+  # (uses austin-python).
+
+  passthru = {
+    tests.austin-version = testers.testVersion {
+      package = austin;
+    };
+    tests.austinp-version = testers.testVersion {
+      package = austin;
+      command = "austinp --version";
+    };
+  };
+
+  meta = with lib; {
+    description = "Python frame stack sampler for CPython";
+    homepage = "https://github.com/p403n1x87/austin";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ delroth ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e22c11fa37ff..e5d7d19bf9cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16309,6 +16309,8 @@ with pkgs;
 
   astyle = callPackage ../development/tools/misc/astyle { };
 
+  austin = callPackage ../development/tools/profiling/austin { };
+
   automaticcomponenttoolkit = callPackage ../development/tools/misc/automaticcomponenttoolkit { };
 
   aviator = callPackage ../development/tools/misc/aviator { };
