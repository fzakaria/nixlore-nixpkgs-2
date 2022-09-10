From: "Alain Zscheile" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zix: init at unstable-2022-09-08
Date: Sat, 10 Sep 2022 23:36:25 +0000
Message-ID: <190730.patch.a790c6c6eae3@nixpkgs.nixlore.dev>
In-Reply-To: <190730@nixpkgs.nixlore.dev>
References: <190730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190730/commits/a790c6c6eae3e0b9ba3aed10369b4b0d0ea83f79
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zix/default.nix | 38 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/libraries/zix/default.nix

diff --git a/pkgs/development/libraries/zix/default.nix b/pkgs/development/libraries/zix/default.nix
new file mode 100644
index 000000000000..1d609eb07e70
--- /dev/null
+++ b/pkgs/development/libraries/zix/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, meson
+, ninja
+}:
+
+stdenv.mkDerivation {
+  pname = "zix";
+  version = "unstable-2022-09-08";
+
+  outputs = [ "out" "dev" ];
+
+  src = fetchFromGitLab {
+    owner = "drobilla";
+    repo = "zix";
+    # the repo doesn't have any releases yet
+    rev = "a0293511f4d82d7cb800f568ff5c0d82be5c40c7";
+    hash = "sha256-HxFIb/ux2YLVHrlgNOtxQsoQzCEPvAEG8UVXU2qN9Io=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  mesonFlags = [ "-Dbenchmarks=disabled" ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "http://drobilla.net/software/zix";
+    description = "A lightweight C99 portability and data structure library";
+    license = licenses.isc;
+    maintainers = [ maintainers.zseri ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 743a244d5a4f..e4e7fd057233 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23002,6 +23002,8 @@ with pkgs;
 
   zita-resampler = callPackage ../development/libraries/audio/zita-resampler { };
 
+  zix = callPackage ../development/libraries/zix { };
+
   zz = callPackage ../development/compilers/zz { };
 
   zziplib = callPackage ../development/libraries/zziplib { };
