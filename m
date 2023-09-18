From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] elvish: refactor
Date: Mon, 18 Sep 2023 17:34:59 +0000
Message-ID: <255936.patch.deaa7c4e4d55@nixpkgs.nixlore.dev>
In-Reply-To: <255936@nixpkgs.nixlore.dev>
References: <255936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255936/commits/deaa7c4e4d550a6f973e31bef7e1fa969b963cf5
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- move installCheck to passthru.tests
- migrate to by-name
---
 pkgs/by-name/el/elvish/package.nix            | 53 +++++++++++++++
 .../el/elvish/tests/expect-version.elv        |  8 +++
 .../el/elvish/tests/expect-version.nix        | 25 +++++++
 pkgs/shells/elvish/default.nix                | 68 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 86 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/el/elvish/package.nix
 create mode 100644 pkgs/by-name/el/elvish/tests/expect-version.elv
 create mode 100644 pkgs/by-name/el/elvish/tests/expect-version.nix
 delete mode 100644 pkgs/shells/elvish/default.nix

diff --git a/pkgs/by-name/el/elvish/package.nix b/pkgs/by-name/el/elvish/package.nix
new file mode 100644
index 000000000000..0069dad4f0c6
--- /dev/null
+++ b/pkgs/by-name/el/elvish/package.nix
@@ -0,0 +1,53 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, callPackage
+}:
+
+let
+  pname = "elvish";
+  version = "0.19.2";
+in
+buildGoModule {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "elves";
+    repo = "elvish";
+    rev = "v${version}";
+    hash = "sha256-eCPJXCgmMvrJ2yVqYgXHXJWb6Ec0sutc91LNs4yRBYk=";
+  };
+
+  vendorHash = "sha256-VMI20IP1jVkUK3rJm35szaFDfZGEEingUEL/xfVJ1cc=";
+
+  subPackages = [ "cmd/elvish" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X src.elv.sh/pkg/buildinfo.Version==${version}"
+  ];
+
+  strictDeps = true;
+
+  doCheck = false;
+
+  passthru = {
+    shellPath = "/bin/elvish";
+    tests = {
+      expectVersion = callPackage ./tests/expect-version.nix { };
+    };
+  };
+
+  meta = {
+    homepage = "https://elv.sh/";
+    description = "A friendly and expressive command shell";
+    longDescription = ''
+      Elvish is a friendly interactive shell and an expressive programming
+      language. It runs on Linux, BSDs, macOS and Windows. Despite its pre-1.0
+      status, it is already suitable for most daily interactive use.
+    '';
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/by-name/el/elvish/tests/expect-version.elv b/pkgs/by-name/el/elvish/tests/expect-version.elv
new file mode 100644
index 000000000000..72f8c081f61b
--- /dev/null
+++ b/pkgs/by-name/el/elvish/tests/expect-version.elv
@@ -0,0 +1,8 @@
+fn expect {|key expected|
+  var actual = $buildinfo[$key]
+  if (not-eq $actual $expected) {
+    fail '$buildinfo['$key']: expected '(to-string $expected)', got '(to-string $actual)
+  }
+}
+
+expect version @version@
diff --git a/pkgs/by-name/el/elvish/tests/expect-version.nix b/pkgs/by-name/el/elvish/tests/expect-version.nix
new file mode 100644
index 000000000000..406f2131199d
--- /dev/null
+++ b/pkgs/by-name/el/elvish/tests/expect-version.nix
@@ -0,0 +1,25 @@
+{ lib
+, stdenv
+, elvish
+, substituteAll
+}:
+
+stdenv.mkDerivation {
+  pname = "elvish-simple-test";
+  inherit (elvish) version;
+
+  nativeBuildInputs = [ elvish ];
+
+  dontInstall = true;
+
+  buildCommand = ''
+    elvish ${substituteAll {
+      src = ./expect-version.elv;
+      inherit (elvish) version;
+    }}
+
+    touch $out
+  '';
+
+  meta.timeout = 10;
+}
diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
deleted file mode 100644
index 1bd0c138c9c0..000000000000
--- a/pkgs/shells/elvish/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, runCommand
-}:
-
-let
-  pname = "elvish";
-  version = "0.19.2";
-  shellPath = "/bin/elvish";
-in
-buildGoModule {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    owner = "elves";
-    repo = "elvish";
-    rev = "v${version}";
-    hash = "sha256-eCPJXCgmMvrJ2yVqYgXHXJWb6Ec0sutc91LNs4yRBYk=";
-  };
-
-  vendorHash = "sha256-VMI20IP1jVkUK3rJm35szaFDfZGEEingUEL/xfVJ1cc=";
-
-  subPackages = [ "cmd/elvish" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X src.elv.sh/pkg/buildinfo.Version==${version}"
-  ];
-
-  strictDeps = true;
-
-  doCheck = false;
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out${shellPath} -c "
-      fn expect {|key expected|
-        var actual = \$buildinfo[\$key]
-        if (not-eq \$actual \$expected) {
-          fail '\$buildinfo['\$key']: expected '(to-string \$expected)', got '(to-string \$actual)
-        }
-      }
-
-      expect version ${version}
-    "
-
-    runHook postInstallCheck
-  '';
-
-  passthru = {
-    inherit shellPath;
-  };
-
-  meta = {
-    homepage = "https://elv.sh/";
-    description = "A friendly and expressive command shell";
-    longDescription = ''
-      Elvish is a friendly interactive shell and an expressive programming
-      language. It runs on Linux, BSDs, macOS and Windows. Despite its pre-1.0
-      status, it is already suitable for most daily interactive use.
-    '';
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ vrthra AndersonTorres ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c38f608c822f..ee6c03e3fae1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3749,8 +3749,6 @@ with pkgs;
 
   sedutil = callPackage ../tools/security/sedutil { };
 
-  elvish = callPackage ../shells/elvish { };
-
   emplace = callPackage ../tools/package-management/emplace { };
 
   enchive = callPackage ../tools/security/enchive { };
