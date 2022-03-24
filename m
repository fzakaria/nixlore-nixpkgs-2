From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/46] ocamlPackages.tezos-base58: init at 1.0.0
Date: Thu, 24 Mar 2022 17:37:24 +0000
Message-ID: <165661.patch.ac2c5a09bdf1@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/ac2c5a09bdf144d938a6e45d7e524bf944502c9b
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/tezos-base58/default.nix    | 23 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/tezos-base58/default.nix

diff --git a/pkgs/development/ocaml-modules/tezos-base58/default.nix b/pkgs/development/ocaml-modules/tezos-base58/default.nix
new file mode 100644
index 000000000000..c64940d7236b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tezos-base58/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildDunePackage, fetchFromGitHub, zarith, digestif, fmt }:
+
+buildDunePackage rec {
+  pname = "tezos-base58";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "tarides";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-0qR/J0oIzCSyBr0nwVJR6Yg66OO6DJtCVwJ/IC+dQyM=";
+  };
+
+  propagatedBuildInputs = [ zarith digestif fmt ];
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/tarides/tezos-base58";
+    description = "Base58 encoding for Tezos";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ulrikstrid ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 801dece29e98..569957c14ff9 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1414,6 +1414,8 @@ let
 
     terminal_size = callPackage ../development/ocaml-modules/terminal_size { };
 
+    tezos-base58 = callPackage ../development/ocaml-modules/tezos-base58 { };
+
     theora = callPackage ../development/ocaml-modules/theora { };
 
     toml = callPackage ../development/ocaml-modules/toml { };
