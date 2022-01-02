From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nymphrpc: init at 0.1-alpha1
Date: Sun, 02 Jan 2022 19:52:16 +0000
Message-ID: <153249.patch.ff090a9a35c6@nixpkgs.nixlore.dev>
In-Reply-To: <153249@nixpkgs.nixlore.dev>
References: <153249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153249/commits/ff090a9a35c6de3911eaafd407ff37b9893ec3d3
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/nymphrpc/default.nix            | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/nymphrpc/default.nix

diff --git a/pkgs/development/libraries/nymphrpc/default.nix b/pkgs/development/libraries/nymphrpc/default.nix
new file mode 100644
index 000000000000..6c307443c8c6
--- /dev/null
+++ b/pkgs/development/libraries/nymphrpc/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, lib, fetchFromGitHub, poco }:
+
+stdenv.mkDerivation rec {
+  pname = "NymphRPC";
+  version = "0.1-alpha1";
+
+  src = fetchFromGitHub {
+    owner = "MayaPosch";
+    repo = "NymphRPC";
+    rev = "v${version}";
+    sha256 = "sha256-UkCO/dPJBero/RLGs3CAuwasLhql1g3mVwKpmPkIXQY=";
+  };
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  buildInputs = [ poco ];
+
+  meta = with lib; {
+    description = "A compact, C++-based Remote Procedure Call (RPC) library";
+    homepage = "https://github.com/MayaPosch/NymphRPC";
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ aanderse ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7deb5366ec85..dca40c69e248 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27402,6 +27402,8 @@ with pkgs;
 
   nwg-wrapper = callPackage ../applications/misc/nwg-wrapper { };
 
+  nymphrpc = callPackage ../development/libraries/nymphrpc { };
+
   ocenaudio = callPackage ../applications/audio/ocenaudio { };
 
   onlyoffice-bin = callPackage ../applications/office/onlyoffice-bin { };
