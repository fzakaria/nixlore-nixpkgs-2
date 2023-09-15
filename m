From: "techknowlogick" <techknowlogick@gitea.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfpm: migrate to by-name
Date: Fri, 15 Sep 2023 07:09:06 +0000
Message-ID: <255240.patch.55b2d912bb13@nixpkgs.nixlore.dev>
In-Reply-To: <255240@nixpkgs.nixlore.dev>
References: <255240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255240/commits/55b2d912bb1377bb59a0dcd62b87dec4e64b140c
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfpm/package.nix              | 44 +++++++++++++++++++
 .../tools/package-management/nfpm/default.nix | 44 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/nf/nfpm/package.nix
 delete mode 100644 pkgs/tools/package-management/nfpm/default.nix

diff --git a/pkgs/by-name/nf/nfpm/package.nix b/pkgs/by-name/nf/nfpm/package.nix
new file mode 100644
index 000000000000..f1bad0bf7f4e
--- /dev/null
+++ b/pkgs/by-name/nf/nfpm/package.nix
@@ -0,0 +1,44 @@
+{ stdenv
+, lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, buildPackages
+}:
+
+buildGoModule rec {
+  pname = "nfpm";
+  version = "2.32.0";
+
+  src = fetchFromGitHub {
+    owner = "goreleaser";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-qxxa7V96cJJLu9Ki2NL5UreRyiR9sPhIVA9cllF4y70=";
+  };
+
+  vendorHash = "sha256-lVejUufXI5Ihv7hU1N8/MHrwUgIfaHmcj1MR0RTsKVU=";
+
+  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall =
+    let emulator = stdenv.hostPlatform.emulator buildPackages;
+    in ''
+      ${emulator} $out/bin/nfpm man > nfpm.1
+      installManPage ./nfpm.1
+      installShellCompletion --cmd nfpm \
+        --bash <(${emulator} $out/bin/nfpm completion bash) \
+        --fish <(${emulator} $out/bin/nfpm completion fish) \
+        --zsh  <(${emulator} $out/bin/nfpm completion zsh)
+    '';
+
+  meta = with lib; {
+    description = "A simple deb and rpm packager written in Go";
+    homepage = "https://github.com/goreleaser/nfpm";
+    changelog = "https://github.com/goreleaser/nfpm/releases/tag/v${version}";
+    maintainers = with maintainers; [ marsam techknowlogick caarlos0 ];
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/tools/package-management/nfpm/default.nix b/pkgs/tools/package-management/nfpm/default.nix
deleted file mode 100644
index f1bad0bf7f4e..000000000000
--- a/pkgs/tools/package-management/nfpm/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ stdenv
-, lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, buildPackages
-}:
-
-buildGoModule rec {
-  pname = "nfpm";
-  version = "2.32.0";
-
-  src = fetchFromGitHub {
-    owner = "goreleaser";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-qxxa7V96cJJLu9Ki2NL5UreRyiR9sPhIVA9cllF4y70=";
-  };
-
-  vendorHash = "sha256-lVejUufXI5Ihv7hU1N8/MHrwUgIfaHmcj1MR0RTsKVU=";
-
-  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall =
-    let emulator = stdenv.hostPlatform.emulator buildPackages;
-    in ''
-      ${emulator} $out/bin/nfpm man > nfpm.1
-      installManPage ./nfpm.1
-      installShellCompletion --cmd nfpm \
-        --bash <(${emulator} $out/bin/nfpm completion bash) \
-        --fish <(${emulator} $out/bin/nfpm completion fish) \
-        --zsh  <(${emulator} $out/bin/nfpm completion zsh)
-    '';
-
-  meta = with lib; {
-    description = "A simple deb and rpm packager written in Go";
-    homepage = "https://github.com/goreleaser/nfpm";
-    changelog = "https://github.com/goreleaser/nfpm/releases/tag/v${version}";
-    maintainers = with maintainers; [ marsam techknowlogick caarlos0 ];
-    license = with licenses; [ mit ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 686ba1153771..861860a83054 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10235,8 +10235,6 @@ with pkgs;
 
   nyxt = callPackage ../applications/networking/browsers/nyxt { };
 
-  nfpm = callPackage ../tools/package-management/nfpm { };
-
   nginx-config-formatter = callPackage ../tools/misc/nginx-config-formatter { };
 
   ninka = callPackage ../development/tools/misc/ninka { };
