From: "Mateus Cavalcanti" <mateusdccavalcanti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adding yex-lang interpreter
Date: Sun, 09 Jan 2022 16:07:01 +0000
Message-ID: <154155.patch.e56c5170923a@nixpkgs.nixlore.dev>
In-Reply-To: <154155@nixpkgs.nixlore.dev>
References: <154155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154155/commits/e56c5170923ae7aada412983a55071f5d2a22911
X-GitHub-Login: mateusdcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing useless file

Removing useless files

Update pkgs/development/interpreters/yex-lang/derivation.nix

Co-authored-by: Bobby Rong <rjl931189261@126.com>

Update pkgs/development/interpreters/yex-lang/derivation.nix

Co-authored-by: Bobby Rong <rjl931189261@126.com>

Update pkgs/development/interpreters/yex-lang/derivation.nix

Co-authored-by: Bobby Rong <rjl931189261@126.com>

Changing files

Fixing position

Update pkgs/development/interpreters/yex-lang/default.nix

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>

Update pkgs/development/interpreters/yex-lang/default.nix

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>

Removing white space

Improving description

Update pkgs/development/interpreters/yex-lang/default.nix

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>

Update pkgs/development/interpreters/yex-lang/default.nix

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>

Removing period
---
 .../interpreters/yex-lang/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/interpreters/yex-lang/default.nix

diff --git a/pkgs/development/interpreters/yex-lang/default.nix b/pkgs/development/interpreters/yex-lang/default.nix
new file mode 100644
index 000000000000..87ffb0df0700
--- /dev/null
+++ b/pkgs/development/interpreters/yex-lang/default.nix
@@ -0,0 +1,24 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "yex-lang";
+  version = "unstable-2021-12-25";
+
+  src = fetchFromGitHub {
+    owner = "nonamesc";
+    repo = "yex-lang";
+    rev = "a97def1431b73b8693700f530ec023f1776eaf83";
+    sha256 = "074x9j0ihjpaghnwywq5zyxfad2h6m57c2i58wkz6chma6vcjk08";
+    fetchSubmodules = true;
+  };
+
+  cargoSha256 = "017nszw07gzd2awadasxqyzx4zpb3y6db1zykcixddqxlyg1wwwq";
+
+  meta = with lib; {
+    description = "A cool functional scripting language written in rust";
+    homepage = "https://github.com/yex-lang/yex-lang";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea6272bb365f..1002a5075996 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13893,6 +13893,7 @@ with pkgs;
 
   wasm3 = callPackage ../development/interpreters/wasm3 { };
 
+  yex-lang = callPackage ../development/interpreters/yex-lang { };
 
   ### DEVELOPMENT / MISC
 
