From: "HI" <jakob@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] ADDED NUX PACKAGE
Date: Sat, 20 Nov 2021 23:32:56 +0000
Message-ID: <146820.patch.dbb771467132@nixpkgs.nixlore.dev>
In-Reply-To: <146820@nixpkgs.nixlore.dev>
References: <146820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146820/commits/dbb77146713216f6b8445209ee52cd10584b8456
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ADDED NUX PACKAGE

Update pkgs/tools/misc/nux/default.nix

Co-authored-by: legendofmiracles <30902201+legendofmiracles@users.noreply.github.com>

Update pkgs/tools/misc/nux/default.nix

Co-authored-by: legendofmiracles <30902201+legendofmiracles@users.noreply.github.com>

Update pkgs/tools/misc/nux/default.nix

Co-authored-by: legendofmiracles <30902201+legendofmiracles@users.noreply.github.com>

Fixed a lot of changes! Added myself to maintainers!

Fixed semicolon mistake

Update maintainers/maintainer-list.nix

Co-authored-by: Ryan Burns <52847440+r-burns@users.noreply.github.com>

Sorted Alphabettically

Update maintainers/maintainer-list.nix

Co-authored-by: Ryan Burns <52847440+r-burns@users.noreply.github.com>

Update maintainers/maintainer-list.nix

Co-authored-by: Ryan Burns <52847440+r-burns@users.noreply.github.com>

Update pkgs/tools/misc/nux/default.nix

Co-authored-by: Ryan Burns <52847440+r-burns@users.noreply.github.com>

Fixed Maintainers
Gix
---
 maintainers/maintainer-list.nix |  6 ++++++
 pkgs/tools/misc/nux/default.nix | 37 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +-
 3 files changed, 44 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/misc/nux/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cbed76919bdb..99e1345afda1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3072,6 +3072,12 @@
     github = "drewrisinger";
     githubId = 10198051;
     name = "Drew Risinger";
+  };
+   drzoidberg = {
+    email = "jakob@mast3rsoft.com";
+    github = "jakobneufeld";
+    githubId = 24791219;
+    name = "Jakob Neufeld";
   };
   drupol = {
     name = "Pol Dellaiera";
diff --git a/pkgs/tools/misc/nux/default.nix b/pkgs/tools/misc/nux/default.nix
new file mode 100644
index 000000000000..6d2921c43306
--- /dev/null
+++ b/pkgs/tools/misc/nux/default.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv
+, fetchFromGitHub
+, rustPlatform
+, asciidoctor
+, installShellFiles
+, pkg-config
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nux";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "NuxPackage";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-LgA/Jnhcf063JbfG2gXXOq/r+gndxiarj3UazI7EmLs=";
+  };
+
+  cargoSha256 = "sha256-wfUr3dcdALMEgJ6CaXhK4Gqk6xflCnov9tELA63drV4=";
+
+  preFixup = ''
+    installManPage $releaseDir/build/nux-*/out/nux.1
+    installShellCompletion $releaseDir/build/nux-*/out/nux.{bash,fish}
+    installShellCompletion $releaseDir/build/nux-*/out/_nux
+
+  '';
+  nativeBuildInputs = [ asciidoctor installShellFiles ];
+  buildInputs = [ pkg-config ];
+
+  meta = with lib; {
+    description = "A wrapper over the nix cli";
+    homepage = "https://github.com/NuxPackage/nux";
+    license = with licenses; [ gpl3 ];
+    maintainers = with maintainers; [ drzoidberg ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1dc55d20c1f..f6795b617283 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30394,7 +30394,7 @@ with pkgs;
   neverball = callPackage ../games/neverball { };
 
   nexuiz = callPackage ../games/nexuiz { };
-
+  nux = callPackage ../tools/misc/nux { };
   ninvaders = callPackage ../games/ninvaders { };
 
   njam = callPackage ../games/njam { };
