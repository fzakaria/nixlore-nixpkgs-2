From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zincsearch: 0.3.5 -> 0.4.5, rename from zinc
Date: Fri, 24 Feb 2023 12:32:20 +0000
Message-ID: <218017.patch.196a0c745737@nixpkgs.nixlore.dev>
In-Reply-To: <218017@nixpkgs.nixlore.dev>
References: <218017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218017/commits/196a0c7457377d7283c4886c7e7e900b0904c490
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renamed existing zinc package to zincsearch following upstream.
---
 pkgs/servers/search/zinc/default.nix       | 56 ---------------------
 pkgs/servers/search/zincsearch/default.nix | 58 ++++++++++++++++++++++
 pkgs/top-level/aliases.nix                 |  1 +
 pkgs/top-level/all-packages.nix            |  2 +-
 4 files changed, 60 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/servers/search/zinc/default.nix
 create mode 100644 pkgs/servers/search/zincsearch/default.nix

diff --git a/pkgs/servers/search/zinc/default.nix b/pkgs/servers/search/zinc/default.nix
deleted file mode 100644
index 3c844ee5eb8f..000000000000
--- a/pkgs/servers/search/zinc/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, buildNpmPackage
-}:
-let
-  version = "0.3.6";
-  src = fetchFromGitHub {
-    owner = "zinclabs";
-    repo = "zinc";
-    rev = "v${version}";
-    sha256 = "sha256-7pPVX/jdHN7EMss6/uRZqJO+zDfDLZv/iG5iboB+s64=";
-  };
-
-  webui = buildNpmPackage {
-    inherit src version;
-    pname = "zinc-ui";
-
-    sourceRoot = "source/web";
-
-    npmDepsHash = "sha256-clRijS+hxWc1LwlAKjEEk/6XPBYC6CcLq5g/ry4a04g=";
-
-    CYPRESS_INSTALL_BINARY = 0; # cypress tries to download binaries otherwise
-
-    installPhase = ''
-      mkdir -p $out/share
-      mv dist $out/share/zinc-ui
-    '';
-  };
-in
-buildGoModule rec {
-  pname = "zinc";
-  inherit src version;
-
-  preBuild = ''
-    cp -r ${webui}/share/zinc-ui web/dist
-  '';
-
-  vendorHash = "sha256-akjb0cxHbITKS26c+7lVSHWO/KRoQVVKzAOra+tdAD8=";
-  subPackages = [ "cmd/zinc" ];
-
-  CGO_ENABLED = 0;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/zinclabs/zinc/pkg/meta.Version=${version}"
-  ];
-
-  meta = with lib; {
-    description = "A lightweight alternative to elasticsearch that requires minimal resources, written in Go";
-    homepage = "https://github.com/zinclabs/zinc";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dit7ya ];
-  };
-}
diff --git a/pkgs/servers/search/zincsearch/default.nix b/pkgs/servers/search/zincsearch/default.nix
new file mode 100644
index 000000000000..a6079b75d91c
--- /dev/null
+++ b/pkgs/servers/search/zincsearch/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, buildNpmPackage
+}:
+
+let
+  version = "0.4.5";
+  src = fetchFromGitHub {
+    owner = "zinclabs";
+    repo = "zincsearch";
+    rev = "v${version}";
+    hash = "sha256-V4eI7cur+KI+PEcplQJdTBaT0czpN0ENN30W5rrzE+k=";
+  };
+
+  webui = buildNpmPackage {
+    inherit src version;
+    pname = "zinc-ui";
+
+    sourceRoot = "source/web";
+
+    npmDepsHash = "sha256-2AjUaEOn2Tj+X4f42SvNq1kX07WxkB1sl5KtGdCjbdw=";
+
+    env = {
+      CYPRESS_INSTALL_BINARY = 0; # cypress tries to download binaries otherwise
+    };
+
+    installPhase = ''
+      mkdir -p $out/share
+      mv dist $out/share/zinc-ui
+    '';
+  };
+in
+
+buildGoModule rec {
+  pname = "zincsearch";
+  inherit src version;
+
+  preBuild = ''
+    cp -r ${webui}/share/zinc-ui web/dist
+  '';
+
+  vendorHash = "sha256-TYs1iRUA4WC3iMS508c7jUC3Co86CKYjL5WFlnoyPhg=";
+  subPackages = [ "cmd/zincsearch" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/zinclabs/zincsearch/pkg/meta.Version=${version}"
+  ];
+
+  meta = with lib; {
+    description = "A lightweight alternative to elasticsearch that requires minimal resources, written in Go";
+    homepage = "https://zinc.dev";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 180db96ab8ac..1d6f70adf7a7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1716,6 +1716,7 @@ mapAliases ({
   zdfmediathk = throw "'zdfmediathk' has been renamed to/replaced by 'mediathekview'"; # Converted to throw 2022-02-22
   zimreader = throw "zimreader has been removed from nixpkgs as it has been replaced by kiwix-serve and stopped working with modern zimlib versions"; # Added 2021-03-28
   zimwriterfs = throw "zimwriterfs is now part of zim-tools"; # Added 2022-06-10.
+  zinc = throw "zinc was renamed to zincsearch"; # Added 2023-05-28
   zq = zed.overrideAttrs (old: { meta = old.meta // { mainProgram = "zq"; }; }); # Added 2023-02-06
 
   # TODO(ekleog): add ‘wasm’ alias to ‘ocamlPackages.wasm’ after 19.03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ebc8418f09b2..3fa88c512350 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13826,7 +13826,7 @@ with pkgs;
 
   zip = callPackage ../tools/archivers/zip { };
 
-  zinc = callPackage ../servers/search/zinc { };
+  zincsearch = callPackage ../servers/search/zincsearch { };
 
   zkfuse = callPackage ../tools/filesystems/zkfuse { };
 
