From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lapce: init at 0.0.2
Date: Tue, 14 Dec 2021 21:37:52 +0000
Message-ID: <150766.patch.4fae2ec20c4e@nixpkgs.nixlore.dev>
In-Reply-To: <150766@nixpkgs.nixlore.dev>
References: <150766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150766/commits/4fae2ec20c4e4bf3c0e8d8387c47935a9428f060
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is currently not working as the same crate is being
pulled from two different sources. The nix rust build platform does not
like this and throws an error while building.
---
 pkgs/applications/editors/lapce/default.nix | 27 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/editors/lapce/default.nix

diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
new file mode 100644
index 000000000000..57b52ef289e1
--- /dev/null
+++ b/pkgs/applications/editors/lapce/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lapce";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "lapce";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "gmkdBvIzDqXydeVINlAu67wkxnMBEycVVB9aakfj6Aw=";
+  };
+
+  cargoSha256 = lib.fakeSha256;
+
+  meta = with lib; {
+    description = "Lightning-fast and Powerful Code Editor written in Rust";
+    homepage = "https://github.com/lapce/lapce";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      alexnortung
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fe1ca35ec39..9d41381150da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31477,6 +31477,8 @@ with pkgs;
   lapack-reference = callPackage ../development/libraries/science/math/liblapack { };
   liblapack = lapack-reference;
 
+  lapce = callPackage ../applications/editors/lapce { };
+
   libbraiding = callPackage ../development/libraries/science/math/libbraiding { };
 
   libhomfly = callPackage ../development/libraries/science/math/libhomfly { };
