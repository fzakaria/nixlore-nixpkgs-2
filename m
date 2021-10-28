From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tezos-node: init at 11.1
Date: Thu, 28 Oct 2021 07:47:51 +0000
Message-ID: <143320.patch.f30d5afabab7@nixpkgs.nixlore.dev>
In-Reply-To: <143320@nixpkgs.nixlore.dev>
References: <143320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143320/commits/f30d5afabab7fcf0c3dc79f84013d3d521e10a69
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/tezos/node.nix | 67 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/applications/blockchains/tezos/node.nix

diff --git a/pkgs/applications/blockchains/tezos/node.nix b/pkgs/applications/blockchains/tezos/node.nix
new file mode 100644
index 000000000000..8699ed6d8e8e
--- /dev/null
+++ b/pkgs/applications/blockchains/tezos/node.nix
@@ -0,0 +1,67 @@
+{ lib
+, fetchFromGitLab
+, ocamlPackages
+, curl
+, coreutils
+, util-linux
+, makeWrapper
+, zcash
+}:
+
+ocamlPackages.buildDunePackage rec {
+  pname = "tezos-node";
+  inherit (ocamlPackages.tezos-stdlib) version useDune2;
+  src = "${ocamlPackages.tezos-stdlib.base_src}/src/bin_node";
+
+  propagatedBuildInputs = [ zcash ];
+
+  buildInputs = with ocamlPackages; [
+    tezos-base
+    tezos-version
+    tezos-rpc-http-server
+    tezos-p2p
+    tezos-shell
+    tezos-workers
+    tezos-protocol-updater
+    tezos-validator
+    tezos-genesis.embedded-protocol
+    tezos-genesis-carthagenet.embedded-protocol
+    tezos-demo-counter.embedded-protocol
+    tezos-alpha.embedded-protocol
+    tezos-demo-noops.embedded-protocol
+    tezos-000-Ps9mPmXa.embedded-protocol
+    tezos-001-PtCJ7pwo.embedded-protocol
+    tezos-002-PsYLVpVv.embedded-protocol
+    tezos-003-PsddFKi3.embedded-protocol
+    tezos-004-Pt24m4xi.embedded-protocol
+    tezos-005-PsBABY5H.embedded-protocol
+    tezos-005-PsBabyM1.embedded-protocol
+    tezos-006-PsCARTHA.embedded-protocol
+    tezos-007-PsDELPH1.embedded-protocol
+    tezos-008-PtEdo2Zk.embedded-protocol
+    tezos-009-PsFLoren.embedded-protocol
+    tezos-010-PtGRANAD.embedded-protocol
+    tezos-011-PtHangz2.embedded-protocol
+    tezos-008-PtEdo2Zk.protocol-plugin-registerer
+    tezos-009-PsFLoren.protocol-plugin-registerer
+    tezos-010-PtGRANAD.protocol-plugin-registerer
+    tezos-011-PtHangz2.protocol-plugin-registerer
+    tezos-alpha.protocol-plugin-registerer
+    tezos-010-PtGRANAD.protocol-plugin
+    tezos-011-PtHangz2.protocol-plugin
+    cmdliner
+    lwt-exit
+    tls
+    cstruct
+  ];
+
+  checkInputs = with ocamlPackages; [
+    tezos-base-test-helpers
+  ];
+
+  postInstall = ''
+    patchShebangs tezos-sandboxed-node.sh
+  '';
+
+  doCheck = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a29312d19b3d..398c3c8e1c38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30473,6 +30473,8 @@ with pkgs;
 
   tessera = callPackage ../applications/blockchains/tessera { };
 
+  tezos-node = callPackage ../applications/blockchains/tezos/node.nix { ocamlPackages = ocaml-ng.ocamlPackages_4_12; };
+
   vertcoin  = libsForQt514.callPackage ../applications/blockchains/vertcoin {
     boost = boost165;
     withGui = true;
