From: "Mihalis Rasoulis" <rassmike@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] passage: init at 0.1.0
Date: Sat, 20 Mar 2021 01:08:26 +0000
Message-ID: <117000.patch.e40682d304d2@nixpkgs.nixlore.dev>
In-Reply-To: <117000@nixpkgs.nixlore.dev>
References: <117000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117000/commits/e40682d304d2901bf36ad96998c7ad0379313d89
X-GitHub-Login: rassmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  6 +++++
 pkgs/tools/security/passage/default.nix | 34 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/security/passage/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 601487c4f774..a483eed4ddb2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10942,4 +10942,10 @@
     github = "zupo";
     githubId = 311580;
   };
+  rassmike = {
+    name = "Mihalis Rasoulis";
+    email = "rassmike@gmail.com";
+    github = "rassmike";
+    githubId = 23300548;
+  };
 }
diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
new file mode 100644
index 000000000000..c9d9bf46f82e
--- /dev/null
+++ b/pkgs/tools/security/passage/default.nix
@@ -0,0 +1,34 @@
+{ lib, rustPlatform, installShellFiles, asciidoctor, xorg, python3, passAlias ? false }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "passage";
+  version = "0.1.0";
+
+  src = builtins.fetchGit {
+    url = "https://git.sr.ht/~gpanders/passage";
+    ref = "master";
+    rev = "9bddfe8e03b39ceccfa736e88924d3b4cb59748f";
+  };
+
+  cargoSha256 = "06clfavpxc7a11jxml0vkw8x7lya5kipv8xyi59f8fqsksj79k8m";
+
+  nativeBuildInputs = [ asciidoctor python3 installShellFiles ];
+  buildInputs = [ xorg.libxcb.dev ];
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
