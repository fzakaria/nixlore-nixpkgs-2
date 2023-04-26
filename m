From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crc: add Microshift
Date: Wed, 26 Apr 2023 09:10:23 +0000
Message-ID: <228293.patch.8fd826bb81e2@nixpkgs.nixlore.dev>
In-Reply-To: <228293@nixpkgs.nixlore.dev>
References: <228293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228293/commits/8fd826bb81e2207f0d82a1c9e29943085b414f00
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/crc/default.nix | 12 +++++++-----
 pkgs/applications/networking/cluster/crc/update.sh   |  6 ++++++
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
index 6f975de875db..ca10926204a6 100644
--- a/pkgs/applications/networking/cluster/crc/default.nix
+++ b/pkgs/applications/networking/cluster/crc/default.nix
@@ -10,16 +10,17 @@
 }:
 
 let
-  openShiftVersion = "4.12.5";
+  openShiftVersion = "4.12.9";
   okdVersion = "4.12.0-0.okd-2023-02-18-033438";
-  podmanVersion = "4.3.1";
+  podmanVersion = "4.4.1";
+  microshiftVersion = "4.12.9";
   writeKey = "cvpHsNcmGCJqVzf6YxrSnVlwFSAZaYtp";
-  gitHash = "sha256-zk/26cG2Rt3jpbhKgprtq2vx7pIQVi7cPUA90uoQa80=";
+  gitHash = "sha256-T2aRzIRcuSWFJcAV/nDIYY35cdfkWCazz1Ks694MAAI=";
 in
 buildGoModule rec {
-  version = "2.15.0";
+  version = "2.17.0";
   pname = "crc";
-  gitCommit = "72256c3cb00ac01519b26658dd5cfb0dd09b37a1";
+  gitCommit = "44e15711937b9bfec4f0447097e3f1fbbfd282ee";
   modRoot = "cmd/crc";
 
   src = fetchFromGitHub {
@@ -48,6 +49,7 @@ buildGoModule rec {
     "-X github.com/crc-org/crc/pkg/crc/version.ocpVersion=${openShiftVersion}"
     "-X github.com/crc-org/crc/pkg/crc/version.okdVersion=${okdVersion}"
     "-X github.com/crc-org/crc/pkg/crc/version.podmanVersion=${podmanVersion}"
+    "-X github.com/crc-org/crc/pkg/crc/version.microshiftVersion=${microshiftVersion}"
     "-X github.com/crc-org/crc/pkg/crc/version.commitSha=${builtins.substring 0 8 gitCommit}"
     "-X github.com/crc-org/crc/pkg/crc/segment.WriteKey=${writeKey}"
   ];
diff --git a/pkgs/applications/networking/cluster/crc/update.sh b/pkgs/applications/networking/cluster/crc/update.sh
index 6114ee46bc09..d6d8bf21cad4 100755
--- a/pkgs/applications/networking/cluster/crc/update.sh
+++ b/pkgs/applications/networking/cluster/crc/update.sh
@@ -40,6 +40,9 @@ OKD_VERSION=$(grep 'OKD_VERSION' ${FILE_MAKEFILE} |
 PODMAN_VERSION=$(grep 'PODMAN_VERSION' ${FILE_MAKEFILE} |
     head -n1 | awk '{print $3}')
 
+MICROSHIFT_VERSION=$(grep 'MICROSHIFT_VERSION' ${FILE_MAKEFILE} |
+    head -n1 | awk '{print $3}')
+
 WRITE_KEY=$(grep '$(REPOPATH)/pkg/crc/segment.WriteKey' ${FILE_MAKEFILE} |
     head -n1 | awk '{print $4}' | sed -e 's/$(REPOPATH)\/pkg\/crc\/segment.WriteKey=//g')
 
@@ -61,5 +64,8 @@ sed -i "s|okdVersion = \".*\"|okdVersion = \"${OKD_VERSION:-}\"|" \
 sed -i "s|podmanVersion = \".*\"|podmanVersion = \"${PODMAN_VERSION:-}\"|" \
     ${NIXPKGS_CRC_FOLDER}/default.nix
 
+sed -i "s|microshiftVersion = \".*\"|microshiftVersion = \"${MICROSHIFT_VERSION:-}\"|" \
+    ${NIXPKGS_CRC_FOLDER}/default.nix
+
 sed -i "s|writeKey = \".*\"|writeKey = \"${WRITE_KEY:-}\"|" \
     ${NIXPKGS_CRC_FOLDER}/default.nix
