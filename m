From: "techknowlogick" <techknowlogick@gitea.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: migrate to by-name
Date: Fri, 15 Sep 2023 06:43:37 +0000
Message-ID: <255234.patch.78b81358949a@nixpkgs.nixlore.dev>
In-Reply-To: <255234@nixpkgs.nixlore.dev>
References: <255234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255234/commits/78b81358949acaf9a2b4c9706c360c8ef6802dec
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs/by-name/go/goreleaser/package.nix | 53 +++++++++++++++++++++
 pkgs/tools/misc/goreleaser/default.nix      | 53 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 53 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/pkgs/by-name/go/goreleaser/package.nix
 delete mode 100644 pkgs/tools/misc/goreleaser/default.nix

diff --git a/pkgs/pkgs/by-name/go/goreleaser/package.nix b/pkgs/pkgs/by-name/go/goreleaser/package.nix
new file mode 100644
index 000000000000..714876c0cc68
--- /dev/null
+++ b/pkgs/pkgs/by-name/go/goreleaser/package.nix
@@ -0,0 +1,53 @@
+{ stdenv
+, lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, buildPackages
+}:
+buildGoModule rec {
+  pname = "goreleaser";
+  version = "1.20.0";
+
+  src = fetchFromGitHub {
+    owner = "goreleaser";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "iZqX/03+0koxLTbeUOxpQoEita6S/eszB8kMe/NtDcc=";
+  };
+
+  vendorHash = "sha256-YYFCoLwgx8OBfI4VcWO6AUqNZU2JdgGAJm26koJAzWA=";
+
+  ldflags =
+    [ "-s" "-w" "-X main.version=${version}" "-X main.builtBy=nixpkgs" ];
+
+  # tests expect the source files to be a build repo
+  doCheck = false;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall =
+    let emulator = stdenv.hostPlatform.emulator buildPackages;
+    in ''
+      ${emulator} $out/bin/goreleaser man > goreleaser.1
+      installManPage ./goreleaser.1
+      installShellCompletion --cmd goreleaser \
+        --bash <(${emulator} $out/bin/goreleaser completion bash) \
+        --fish <(${emulator} $out/bin/goreleaser completion fish) \
+        --zsh  <(${emulator} $out/bin/goreleaser completion zsh)
+    '';
+
+  meta = with lib; {
+    description = "Deliver Go binaries as fast and easily as possible";
+    homepage = "https://goreleaser.com";
+    maintainers = with maintainers; [
+      c0deaddict
+      endocrimes
+      sarcasticadmin
+      techknowlogick
+      developer-guy
+      caarlos0
+    ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/tools/misc/goreleaser/default.nix b/pkgs/tools/misc/goreleaser/default.nix
deleted file mode 100644
index 714876c0cc68..000000000000
--- a/pkgs/tools/misc/goreleaser/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ stdenv
-, lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, buildPackages
-}:
-buildGoModule rec {
-  pname = "goreleaser";
-  version = "1.20.0";
-
-  src = fetchFromGitHub {
-    owner = "goreleaser";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "iZqX/03+0koxLTbeUOxpQoEita6S/eszB8kMe/NtDcc=";
-  };
-
-  vendorHash = "sha256-YYFCoLwgx8OBfI4VcWO6AUqNZU2JdgGAJm26koJAzWA=";
-
-  ldflags =
-    [ "-s" "-w" "-X main.version=${version}" "-X main.builtBy=nixpkgs" ];
-
-  # tests expect the source files to be a build repo
-  doCheck = false;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall =
-    let emulator = stdenv.hostPlatform.emulator buildPackages;
-    in ''
-      ${emulator} $out/bin/goreleaser man > goreleaser.1
-      installManPage ./goreleaser.1
-      installShellCompletion --cmd goreleaser \
-        --bash <(${emulator} $out/bin/goreleaser completion bash) \
-        --fish <(${emulator} $out/bin/goreleaser completion fish) \
-        --zsh  <(${emulator} $out/bin/goreleaser completion zsh)
-    '';
-
-  meta = with lib; {
-    description = "Deliver Go binaries as fast and easily as possible";
-    homepage = "https://goreleaser.com";
-    maintainers = with maintainers; [
-      c0deaddict
-      endocrimes
-      sarcasticadmin
-      techknowlogick
-      developer-guy
-      caarlos0
-    ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 686ba1153771..a19b6257057e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8755,8 +8755,6 @@ with pkgs;
 
   gopro = callPackage ../tools/video/gopro { };
 
-  goreleaser = callPackage ../tools/misc/goreleaser { };
-
   goreplay = callPackage ../tools/networking/goreplay { };
 
   gost = callPackage ../tools/networking/gost {
