From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] k3d: rename kube3d to k3d now that attr is free
Date: Tue, 10 May 2022 14:03:06 +0000
Message-ID: <172340.patch.c69ca316dccb@nixpkgs.nixlore.dev>
In-Reply-To: <172340@nixpkgs.nixlore.dev>
References: <172340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172340/commits/c69ca316dccbe788a5e50efc2130f1839da007dc
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This takes the place of the old k3d which was the 3d editor k-3d
---
 .../networking/cluster/k3d/default.nix        | 72 +++++++++++++++++++
 .../networking/cluster/kube3d/default.nix     | 72 -------------------
 pkgs/top-level/aliases.nix                    |  4 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 76 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/k3d/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/kube3d/default.nix

diff --git a/pkgs/applications/networking/cluster/k3d/default.nix b/pkgs/applications/networking/cluster/k3d/default.nix
new file mode 100644
index 000000000000..395010dd4c9a
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k3d/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, k3sVersion ? null
+}:
+
+let
+  hasVPrefix = ver: (builtins.elemAt (lib.stringToCharacters ver) 0) == "v";
+  k3sVersionSet =
+    if k3sVersion != null then
+      if hasVPrefix k3sVersion then throw "k3sVersion should not have a v prefix" else true
+    else
+      false;
+in
+buildGoModule rec {
+  pname = "kube3d";
+  version = "5.4.4";
+
+  src = fetchFromGitHub {
+    owner = "k3d-io";
+    repo = "k3d";
+    rev = "v${version}";
+    sha256 = "sha256-3J25Aj/otKDCWJ+YqAsoJogU2vckZMy7fsS8XR2EMgE=";
+  };
+  vendorSha256 = null;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  excludedPackages = [ "tools" "docgen" ];
+
+  ldflags =
+    let t = "github.com/k3d-io/k3d/v5/version"; in
+    [ "-s" "-w" "-X ${t}.Version=v${version}" ] ++ lib.optionals k3sVersionSet [ "-X ${t}.K3sVersion=v${k3sVersion}" ];
+
+   preCheck = ''
+    # skip test that uses networking
+    substituteInPlace version/version_test.go \
+      --replace "TestGetK3sVersion" "SkipGetK3sVersion"
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd k3d \
+      --bash <($out/bin/k3d completion bash) \
+      --fish <($out/bin/k3d completion fish) \
+      --zsh <($out/bin/k3d completion zsh)
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/k3d --help
+    $out/bin/k3d --version | grep -e "k3d version v${version}" ${lib.optionalString k3sVersionSet "-e \"k3s version v${k3sVersion}\""}
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/k3d-io/k3d/";
+    changelog = "https://github.com/k3d-io/k3d/blob/v${version}/CHANGELOG.md";
+    description = "A helper to run k3s (Lightweight Kubernetes. 5 less than k8s) in a docker container - k3d";
+    longDescription = ''
+      k3s is the lightweight Kubernetes distribution by Rancher: rancher/k3s
+
+      k3d creates containerized k3s clusters. This means, that you can spin up a
+      multi-node k3s cluster on a single machine using docker.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ kuznero jlesquembre ngerstle jk ricochet ];
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "k3d";
+  };
+}
diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
deleted file mode 100644
index 395010dd4c9a..000000000000
--- a/pkgs/applications/networking/cluster/kube3d/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, k3sVersion ? null
-}:
-
-let
-  hasVPrefix = ver: (builtins.elemAt (lib.stringToCharacters ver) 0) == "v";
-  k3sVersionSet =
-    if k3sVersion != null then
-      if hasVPrefix k3sVersion then throw "k3sVersion should not have a v prefix" else true
-    else
-      false;
-in
-buildGoModule rec {
-  pname = "kube3d";
-  version = "5.4.4";
-
-  src = fetchFromGitHub {
-    owner = "k3d-io";
-    repo = "k3d";
-    rev = "v${version}";
-    sha256 = "sha256-3J25Aj/otKDCWJ+YqAsoJogU2vckZMy7fsS8XR2EMgE=";
-  };
-  vendorSha256 = null;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  excludedPackages = [ "tools" "docgen" ];
-
-  ldflags =
-    let t = "github.com/k3d-io/k3d/v5/version"; in
-    [ "-s" "-w" "-X ${t}.Version=v${version}" ] ++ lib.optionals k3sVersionSet [ "-X ${t}.K3sVersion=v${k3sVersion}" ];
-
-   preCheck = ''
-    # skip test that uses networking
-    substituteInPlace version/version_test.go \
-      --replace "TestGetK3sVersion" "SkipGetK3sVersion"
-  '';
-
-  postInstall = ''
-    installShellCompletion --cmd k3d \
-      --bash <($out/bin/k3d completion bash) \
-      --fish <($out/bin/k3d completion fish) \
-      --zsh <($out/bin/k3d completion zsh)
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/k3d --help
-    $out/bin/k3d --version | grep -e "k3d version v${version}" ${lib.optionalString k3sVersionSet "-e \"k3s version v${k3sVersion}\""}
-    runHook postInstallCheck
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/k3d-io/k3d/";
-    changelog = "https://github.com/k3d-io/k3d/blob/v${version}/CHANGELOG.md";
-    description = "A helper to run k3s (Lightweight Kubernetes. 5 less than k8s) in a docker container - k3d";
-    longDescription = ''
-      k3s is the lightweight Kubernetes distribution by Rancher: rancher/k3s
-
-      k3d creates containerized k3s clusters. This means, that you can spin up a
-      multi-node k3s cluster on a single machine using docker.
-    '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ kuznero jlesquembre ngerstle jk ricochet ];
-    platforms = platforms.linux ++ platforms.darwin;
-    mainProgram = "k3d";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 65494772797f..76236044d69c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -769,7 +769,9 @@ mapAliases ({
 
   ### K ###
 
-  k3d = throw "k3d has been removed because it was broken and has seen no release since 2016"; # Added 2022-01-04
+  # k3d was a 3d editing software k-3d - "k3d has been removed because it was broken and has seen no release since 2016" Added 2022-01-04
+  # now kube3d/k3d will take it's place
+  kube3d = k3d; # Added 2022-0705
   k9copy = throw "k9copy has been removed from nixpkgs, as there is no upstream activity"; # Added 2020-11-06
   kafkacat = kcat; # Added 2021-10-07
   kbdKeymaps = throw "kbdKeymaps is not needed anymore since dvp and neo are now part of kbd"; # Added 2021-04-11
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 218711f3c596..6413a4cd5ed7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40104,7 +40104,7 @@ with pkgs;
 
   dapper = callPackage ../development/tools/dapper { };
 
-  kube3d =  callPackage ../applications/networking/cluster/kube3d {
+  k3d = callPackage ../applications/networking/cluster/k3d {
     buildGoModule = buildGo118Module; # tests fail with 1.19
   };
 
