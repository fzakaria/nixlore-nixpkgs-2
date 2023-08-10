From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librecast: init at 0.7-RC3
Date: Thu, 10 Aug 2023 23:52:01 +0000
Message-ID: <248431.patch.4658f5ad469e@nixpkgs.nixlore.dev>
In-Reply-To: <248431@nixpkgs.nixlore.dev>
References: <248431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248431/commits/4658f5ad469ec199e96b0be777b76c7097213b28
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
 .../libraries/librecast/default.nix           | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/librecast/default.nix

diff --git a/pkgs/development/libraries/librecast/default.nix b/pkgs/development/libraries/librecast/default.nix
new file mode 100644
index 000000000000..d25c1e9caff4
--- /dev/null
+++ b/pkgs/development/libraries/librecast/default.nix
@@ -0,0 +1,32 @@
+{
+  stdenv,
+  pkgs,
+  fetchFromGitea,
+  lcrq,
+  lib,
+  libsodium,
+  ...
+}:
+stdenv.mkDerivation rec {
+  name = "librecast";
+  version = "0.7-RC3";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "librecast";
+    repo = "librecast";
+    rev = "v${version}";
+    sha256 = "sha256-AD3MpWg8Lp+VkizwYTuuS2YWM8e0xaMEavVIvwhSZRo=";
+  };
+  buildInputs = [ lcrq libsodium ];
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    homepage = "https://librecast.net/librecast.html";
+    changelog = "https://codeberg.org/librecast/librecast/src/tag/v${version}/CHANGELOG.md";
+    description = "IPv6 multicast library";
+    license = [ licenses.gpl2 licenses.gpl3 ];
+    maintainers = with maintainers; [ albertchae aynish jleightcap ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33193cf576af..00e54cbf7a1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22859,6 +22859,8 @@ with pkgs;
 
   libre = callPackage ../development/libraries/libre { };
 
+  librecast = callPackage ../development/libraries/librecast { };
+
   libredwg = callPackage ../development/libraries/libredwg { };
 
   librem = callPackage ../development/libraries/librem { };
