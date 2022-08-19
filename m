From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apeloader: init at 1.o
Date: Fri, 19 Aug 2022 20:59:03 +0000
Message-ID: <187509.patch.3e1123e4977c@nixpkgs.nixlore.dev>
In-Reply-To: <187509@nixpkgs.nixlore.dev>
References: <187509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187509/commits/3e1123e4977cb0f920580cb5c9dec3ff44d93c46
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/apeloader/default.nix        | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/interpreters/apeloader/default.nix

diff --git a/pkgs/development/interpreters/apeloader/default.nix b/pkgs/development/interpreters/apeloader/default.nix
new file mode 100644
index 000000000000..339da80e7a66
--- /dev/null
+++ b/pkgs/development/interpreters/apeloader/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, cosmopolitan }:
+
+stdenv.mkDerivation {
+  pname = "apeloader";
+  version = "1.o";
+
+  src = cosmopolitan.dist;
+
+  # slashes are significant because upstream uses o/$(MODE)/foo.o
+  buildFlags = "o//ape/ape.elf";
+  enableParallelBuilding = true;
+
+  doInstallCheck = true;
+  dontConfigure = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    install o/ape/ape.elf -D $out/bin/ape
+    runHook postInstall
+  '';
+
+  installCheckPhase = ''
+    $out/bin/ape build/bootstrap/echo.com Hello world!
+  '';
+
+  meta = with lib; {
+    homepage = "https://justine.lol/apeloader/";
+    description = "interpreter for Cosmopolitan C programs";
+    inherit (cosmopolitan.meta) license;
+    mainProgram = "ape";
+    maintainers = teams.cosmopolitan.members;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 519144426cbf..59a1b054c0c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15003,6 +15003,8 @@ with pkgs;
   acl2 = callPackage ../development/interpreters/acl2 { };
   acl2-minimal = callPackage ../development/interpreters/acl2 { certifyBooks = false; };
 
+  apeloader = callPackage ../development/interpreters/apeloader { };
+
   angelscript = callPackage ../development/interpreters/angelscript {};
 
   angelscript_2_22 = callPackage ../development/interpreters/angelscript/2.22.nix {};
