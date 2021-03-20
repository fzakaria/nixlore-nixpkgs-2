From: "Mihalis Rasoulis" <rassmike@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] passage: init at 0.1.0
Date: Sat, 20 Mar 2021 01:08:28 +0000
Message-ID: <117000.patch.5ad9b142b8a2@nixpkgs.nixlore.dev>
In-Reply-To: <117000@nixpkgs.nixlore.dev>
References: <117000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117000/commits/5ad9b142b8a2470faee61722bc9b50a627c7c278
X-GitHub-Login: rassmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/passage/default.nix | 35 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/security/passage/default.nix

diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
new file mode 100644
index 000000000000..62fc1375fb29
--- /dev/null
+++ b/pkgs/tools/security/passage/default.nix
@@ -0,0 +1,35 @@
+{ lib, fetchFromSourcehut, rustPlatform, installShellFiles, asciidoctor, python3, xorg, passAlias ? false }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "passage";
+  version = "0.1.0";
+
+  src = fetchFromSourcehut {
+    owner = "~gpanders";
+    repo = "passage";
+    rev = "9bddfe8e03b39ceccfa736e88924d3b4cb59748f";
+    sha256 = "1vdl02aqxb66nniwgsafq45b1xb53jqsprs7n0liry4gh639rc81";
+  };
+
+  cargoSha256 = "06clfavpxc7a11jxml0vkw8x7lya5kipv8xyi59f8fqsksj79k8m";
+
+  nativeBuildInputs = [ asciidoctor python3 installShellFiles ];
+  buildInputs = [ xorg.libxcb ];
+
+  postBuild = ''
+    asciidoctor doc/passage.1.txt --backend manpage --doctype manpage -o passage.1
+  '';
+
+  postInstall = ''
+    installManPage passage.1
+  '' + lib.optionalString passAlias ''
+    ln -s $out/bin/passage $out/bin/pass
+  '';
+
+  meta = with lib; {
+    description = "passage is a password store utilizing the age encryption library";
+    homepage = "https://sr.ht/~gpanders/passage";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ rassmike ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d47431ae21e2..17459cee2e04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1417,6 +1417,8 @@ in
 
   pass = callPackage ../tools/security/pass { };
 
+  passage = callPackage ../tools/security/passage { };
+
   passphrase2pgp = callPackage ../tools/security/passphrase2pgp { };
 
   pass-git-helper = python3Packages.callPackage ../applications/version-management/git-and-tools/pass-git-helper { };
