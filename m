From: "Alain Zscheile" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zix: init at unstable-2022-09-08
Date: Fri, 09 Sep 2022 16:56:44 +0000
Message-ID: <190526.patch.546414f7f3bf@nixpkgs.nixlore.dev>
In-Reply-To: <190526@nixpkgs.nixlore.dev>
References: <190526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190526/commits/546414f7f3bff8c38f52c689390cfd53c4bc5ef9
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
index 2adcda5f53be..b2240c889b4b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22314,6 +22314,8 @@ with pkgs;
 
   zita-resampler = callPackage ../development/libraries/audio/zita-resampler { };
 
+  zix = callPackage ../development/libraries/zix { };
+
   zz = callPackage ../development/compilers/zz { };
 
   zziplib = callPackage ../development/libraries/zziplib { };
