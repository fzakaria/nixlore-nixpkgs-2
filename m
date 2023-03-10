From: "Slin Lee" <slin@slinlee.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vhs: remove chromium requirement on darwin
Date: Fri, 10 Mar 2023 18:37:32 +0000
Message-ID: <220528.patch.f34aa543ca3d@nixpkgs.nixlore.dev>
In-Reply-To: <220528@nixpkgs.nixlore.dev>
References: <220528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220528/commits/f34aa543ca3d4c0d530df08c1c1c19cfbe459552
X-GitHub-Login: slinlee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vhs/darwin.nix  | 19 +++++++++++++
 pkgs/applications/misc/vhs/default.nix | 37 ++++++++++----------------
 pkgs/applications/misc/vhs/linux.nix   | 20 ++++++++++++++
 3 files changed, 53 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/applications/misc/vhs/darwin.nix
 create mode 100644 pkgs/applications/misc/vhs/linux.nix

diff --git a/pkgs/applications/misc/vhs/darwin.nix b/pkgs/applications/misc/vhs/darwin.nix
new file mode 100644
index 000000000000..f850d4178140
--- /dev/null
+++ b/pkgs/applications/misc/vhs/darwin.nix
@@ -0,0 +1,19 @@
+{ lib, buildGoModule, installShellFiles, fetchFromGitHub, ffmpeg, ttyd, makeWrapper, pname, version, meta, src, vendorHash }:
+
+buildGoModule rec {
+  inherit pname version meta src vendorHash;
+
+  nativeBuildInputs = [ installShellFiles makeWrapper ];
+
+  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
+
+  postInstall = ''
+    wrapProgram $out/bin/vhs --prefix PATH : ${lib.makeBinPath [ ffmpeg ttyd ]}
+    $out/bin/vhs man > vhs.1
+    installManPage vhs.1
+    installShellCompletion --cmd vhs \
+      --bash <($out/bin/vhs completion bash) \
+      --fish <($out/bin/vhs completion fish) \
+      --zsh <($out/bin/vhs completion zsh)
+  '';
+}
diff --git a/pkgs/applications/misc/vhs/default.nix b/pkgs/applications/misc/vhs/default.nix
index a86ddda288be..1db8917cadd7 100644
--- a/pkgs/applications/misc/vhs/default.nix
+++ b/pkgs/applications/misc/vhs/default.nix
@@ -1,9 +1,17 @@
-{ lib, buildGoModule, installShellFiles, fetchFromGitHub, ffmpeg, ttyd, chromium, makeWrapper }:
+{ stdenvNoCC, callPackage, lib, fetchFromGitHub }:
 
-buildGoModule rec {
+let
   pname = "vhs";
   version = "0.3.0";
 
+  meta = with lib; {
+    description = "A tool for generating terminal GIFs with code";
+    homepage = "https://github.com/charmbracelet/vhs";
+    changelog = "https://github.com/charmbracelet/vhs/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ maaslalani penguwin ];
+  };
+
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = pname;
@@ -13,25 +21,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-+BLZ+Ni2dqboqlOEjFNF6oB/vNDlNRCb6AiDH1uSsLw";
 
-  nativeBuildInputs = [ installShellFiles makeWrapper ];
-
-  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
+in
 
-  postInstall = ''
-    wrapProgram $out/bin/vhs --prefix PATH : ${lib.makeBinPath [ chromium ffmpeg ttyd ]}
-    $out/bin/vhs man > vhs.1
-    installManPage vhs.1
-    installShellCompletion --cmd vhs \
-      --bash <($out/bin/vhs completion bash) \
-      --fish <($out/bin/vhs completion fish) \
-      --zsh <($out/bin/vhs completion zsh)
-  '';
-
-  meta = with lib; {
-    description = "A tool for generating terminal GIFs with code";
-    homepage = "https://github.com/charmbracelet/vhs";
-    changelog = "https://github.com/charmbracelet/vhs/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ maaslalani penguwin ];
-  };
-}
+if stdenvNoCC.isDarwin
+then callPackage ./darwin.nix { inherit pname version meta src vendorHash; }
+else callPackage ./linux.nix { inherit pname version meta src vendorHash; }
diff --git a/pkgs/applications/misc/vhs/linux.nix b/pkgs/applications/misc/vhs/linux.nix
new file mode 100644
index 000000000000..ad03e66130b3
--- /dev/null
+++ b/pkgs/applications/misc/vhs/linux.nix
@@ -0,0 +1,20 @@
+{ lib, buildGoModule, installShellFiles, fetchFromGitHub, ffmpeg, ttyd, chromium, makeWrapper, pname, version, meta, src, vendorHash }:
+
+buildGoModule rec {
+  inherit pname version meta src vendorHash;
+
+  nativeBuildInputs = [ installShellFiles makeWrapper ];
+
+  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
+
+  postInstall = ''
+    wrapProgram $out/bin/vhs --prefix PATH : ${lib.makeBinPath [ chromium ffmpeg ttyd ]}
+    $out/bin/vhs man > vhs.1
+    installManPage vhs.1
+    installShellCompletion --cmd vhs \
+      --bash <($out/bin/vhs completion bash) \
+      --fish <($out/bin/vhs completion fish) \
+      --zsh <($out/bin/vhs completion zsh)
+  '';
+
+}
