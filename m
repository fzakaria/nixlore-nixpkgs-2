From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcrq: init at 0.1.0
Date: Thu, 10 Aug 2023 23:40:33 +0000
Message-ID: <248430.patch.7fc81cfe48ab@nixpkgs.nixlore.dev>
In-Reply-To: <248430@nixpkgs.nixlore.dev>
References: <248430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248430/commits/7fc81cfe48ab6a58bc536c89c369ff143a9e312a
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jason Odoom <jasonodoom@gmail.com>
Co-authored-by: Anish Lakhwara <anish+git@lakhwara.com>
Co-authored-by: Dominic Mills <dominic.millz27@gmail.com>
Co-authored-by: Albert Chae <albertchae@users.noreply.github.com>
Co-authored-by: Jack Leightcap <jack@leightcap.com>
Signed-off-by: Jack Leightcap <jack@leightcap.com>
---
 pkgs/development/libraries/lcrq/default.nix | 35 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/lcrq/default.nix

diff --git a/pkgs/development/libraries/lcrq/default.nix b/pkgs/development/libraries/lcrq/default.nix
new file mode 100644
index 000000000000..cb8dae15de6b
--- /dev/null
+++ b/pkgs/development/libraries/lcrq/default.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+  fetchFromGitea,
+  lib,
+  ...
+}:
+stdenv.mkDerivation rec {
+  name = "lcrq";
+  version = "0.1.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "librecast";
+    repo = "lcrq";
+    rev = "v${version}";
+    sha256 = "sha256-s8+uTF6GQ76wG1zoAxqCaVT1J5Rd7vxPKX4zbQx6ro4=";
+  };
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    homepage = "https://librecast.net/lcrq.html";
+    changelog = "https://codeberg.org/librecast/lcrq/src/tag/v${version}/CHANGELOG.md";
+    description = "Librecast RaptorQ library.";
+    license = [ licenses.gpl2 licenses.gpl3 ];
+    maintainers = with maintainers; [
+      albertchae
+      aynish
+      DMills27
+      jasonodoom
+      jleightcap
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6baf1c930ee2..33193cf576af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22138,6 +22138,8 @@ with pkgs;
 
   lcms2 = callPackage ../development/libraries/lcms2 { };
 
+  lcrq = callPackage ../development/libraries/lcrq { };
+
   ldacbt = callPackage ../development/libraries/ldacbt { };
 
   ldb = callPackage ../development/libraries/ldb { };
