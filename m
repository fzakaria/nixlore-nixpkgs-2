From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.rock: init at 0.20.0
Date: Tue, 20 Dec 2022 08:31:49 +0000
Message-ID: <206977.patch.32ad2c11cab0@nixpkgs.nixlore.dev>
In-Reply-To: <206977@nixpkgs.nixlore.dev>
References: <206977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206977/commits/32ad2c11cab067b4a40477a5eb62ebe065fe04c4
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/rock/default.nix            | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/rock/default.nix

diff --git a/pkgs/development/ocaml-modules/rock/default.nix b/pkgs/development/ocaml-modules/rock/default.nix
new file mode 100644
index 000000000000..ae484e937b83
--- /dev/null
+++ b/pkgs/development/ocaml-modules/rock/default.nix
@@ -0,0 +1,35 @@
+{ lib, fetchurl, buildDunePackage
+, bigstringaf
+, hmap
+, httpaf
+, lwt
+, sexplib0
+}:
+
+buildDunePackage rec {
+  pname = "rock";
+  version = "0.20.0";
+  minimalOCamlVersion = "4.08";
+  duneVersion = "3";
+
+  src = fetchurl {
+    url = "https://github.com/rgrinberg/opium/releases/download/${version}/opium-${version}.tbz";
+    hash = "sha256-MmuRhm3pC69TX4t9Sy/yPjnZUuVzwEs8E/EFS1n/L7Y=";
+  };
+
+  propagatedBuildInputs = [
+    bigstringaf
+    hmap
+    httpaf
+    lwt
+    sexplib0
+  ];
+
+  meta = {
+    description = "Minimalist framework to build extensible HTTP servers and clients";
+    homepage = "https://github.com/rgrinberg/opium";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d39e96a7c80d..566b407114c4 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1204,6 +1204,8 @@ let
 
     result = callPackage ../development/ocaml-modules/ocaml-result { };
 
+    rock = callPackage ../development/ocaml-modules/rock { };
+
     samplerate = callPackage ../development/ocaml-modules/samplerate { };
 
     secp256k1 = callPackage ../development/ocaml-modules/secp256k1 {
