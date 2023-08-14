From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cuelang: rename from cue
Date: Mon, 14 Aug 2023 11:04:30 +0000
Message-ID: <249095.patch.b8d1cce54fb1@nixpkgs.nixlore.dev>
In-Reply-To: <249095@nixpkgs.nixlore.dev>
References: <249095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249095/commits/b8d1cce54fb1fa205c833486d2e8eaddf816535e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because I want to include the cue music player.
---
 pkgs/development/tools/cue/default.nix       | 51 --------------------
 pkgs/development/tools/cue/validator.nix     | 17 -------
 pkgs/development/tools/cuelang/default.nix   | 51 ++++++++++++++++++++
 pkgs/development/tools/cuelang/validator.nix | 17 +++++++
 pkgs/top-level/all-packages.nix              |  5 +-
 5 files changed, 71 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/development/tools/cue/default.nix
 delete mode 100644 pkgs/development/tools/cue/validator.nix
 create mode 100644 pkgs/development/tools/cuelang/default.nix
 create mode 100644 pkgs/development/tools/cuelang/validator.nix

diff --git a/pkgs/development/tools/cue/default.nix b/pkgs/development/tools/cue/default.nix
deleted file mode 100644
index 16def898b051..000000000000
--- a/pkgs/development/tools/cue/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ buildGoModule, fetchFromGitHub, lib, installShellFiles, testers, cue }:
-
-buildGoModule rec {
-  pname = "cue";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "cue-lang";
-    repo = "cue";
-    rev = "v${version}";
-    hash = "sha256-1svWb83xbVZIlI9pviCYfQ6Kkp0QRjZwrauL7PPJLts=";
-  };
-
-  postPatch = ''
-    # Disable script tests
-    rm -f cmd/cue/cmd/script_test.go
-  '';
-
-  vendorHash = "sha256-ku4tPTXdnKau0kqnAAEHDdSF4oAC/6SDkTq8cECOiEk=";
-
-  excludedPackages = [ "internal/ci/updatetxtar" "internal/cmd/embedpkg" "internal/cmd/qgo" "pkg/gen" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  ldflags = [ "-s" "-w" "-X cuelang.org/go/cmd/cue/cmd.version=${version}" ];
-
-  postInstall = ''
-    # Completions
-    installShellCompletion --cmd cue \
-      --bash <($out/bin/cue completion bash) \
-      --fish <($out/bin/cue completion fish) \
-      --zsh <($out/bin/cue completion zsh)
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/cue eval - <<<'a: "all good"' > /dev/null
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = cue;
-    command = "cue version";
-  };
-
-  meta = with lib;  {
-    description = "A data constraint language which aims to simplify tasks involving defining and using data";
-    homepage = "https://cuelang.org/";
-    license = lib.licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
-  };
-}
diff --git a/pkgs/development/tools/cue/validator.nix b/pkgs/development/tools/cue/validator.nix
deleted file mode 100644
index cddc3fe342b7..000000000000
--- a/pkgs/development/tools/cue/validator.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ cue, writeShellScript, lib }:
-# `document` must be a fragment of definition or structure that the input data will be matched against.
-# `document` must exist in the Cue schema file provided (`cueSchemaFile`).
-# The result is a script that can be used to validate the input data (JSON/YAML and more can be supported depending on Cue)
-# against the fragment described by `document` or the whole definition.
-# The script will be strict and enforce concrete values, i.e. partial documents are not supported.
-cueSchemaFile: { document ? null }:
-  writeShellScript "validate-using-cue"
-  ''${cue}/bin/cue \
-      --all-errors \
-      --strict \
-      vet \
-      --concrete \
-      "$1" \
-      ${cueSchemaFile} \
-      ${lib.optionalString (document != null) "-d \"${document}\""}
-  ''
diff --git a/pkgs/development/tools/cuelang/default.nix b/pkgs/development/tools/cuelang/default.nix
new file mode 100644
index 000000000000..16def898b051
--- /dev/null
+++ b/pkgs/development/tools/cuelang/default.nix
@@ -0,0 +1,51 @@
+{ buildGoModule, fetchFromGitHub, lib, installShellFiles, testers, cue }:
+
+buildGoModule rec {
+  pname = "cue";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "cue-lang";
+    repo = "cue";
+    rev = "v${version}";
+    hash = "sha256-1svWb83xbVZIlI9pviCYfQ6Kkp0QRjZwrauL7PPJLts=";
+  };
+
+  postPatch = ''
+    # Disable script tests
+    rm -f cmd/cue/cmd/script_test.go
+  '';
+
+  vendorHash = "sha256-ku4tPTXdnKau0kqnAAEHDdSF4oAC/6SDkTq8cECOiEk=";
+
+  excludedPackages = [ "internal/ci/updatetxtar" "internal/cmd/embedpkg" "internal/cmd/qgo" "pkg/gen" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [ "-s" "-w" "-X cuelang.org/go/cmd/cue/cmd.version=${version}" ];
+
+  postInstall = ''
+    # Completions
+    installShellCompletion --cmd cue \
+      --bash <($out/bin/cue completion bash) \
+      --fish <($out/bin/cue completion fish) \
+      --zsh <($out/bin/cue completion zsh)
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/cue eval - <<<'a: "all good"' > /dev/null
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = cue;
+    command = "cue version";
+  };
+
+  meta = with lib;  {
+    description = "A data constraint language which aims to simplify tasks involving defining and using data";
+    homepage = "https://cuelang.org/";
+    license = lib.licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+  };
+}
diff --git a/pkgs/development/tools/cuelang/validator.nix b/pkgs/development/tools/cuelang/validator.nix
new file mode 100644
index 000000000000..cddc3fe342b7
--- /dev/null
+++ b/pkgs/development/tools/cuelang/validator.nix
@@ -0,0 +1,17 @@
+{ cue, writeShellScript, lib }:
+# `document` must be a fragment of definition or structure that the input data will be matched against.
+# `document` must exist in the Cue schema file provided (`cueSchemaFile`).
+# The result is a script that can be used to validate the input data (JSON/YAML and more can be supported depending on Cue)
+# against the fragment described by `document` or the whole definition.
+# The script will be strict and enforce concrete values, i.e. partial documents are not supported.
+cueSchemaFile: { document ? null }:
+  writeShellScript "validate-using-cue"
+  ''${cue}/bin/cue \
+      --all-errors \
+      --strict \
+      vet \
+      --concrete \
+      "$1" \
+      ${cueSchemaFile} \
+      ${lib.optionalString (document != null) "-d \"${document}\""}
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1613c7a2f075..0065ed24cb76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3586,9 +3586,10 @@ with pkgs;
 
   cudd = callPackage ../development/libraries/cudd { };
 
-  cue = callPackage ../development/tools/cue { };
+  cue = cuelang;
+  cuelang = callPackage ../development/tools/cuelang { };
 
-  writeCueValidator = callPackage ../development/tools/cue/validator.nix { };
+  writeCueValidator = callPackage ../development/tools/cuelang/validator.nix { };
 
   cuelsp = callPackage ../development/tools/cuelsp { };
 
