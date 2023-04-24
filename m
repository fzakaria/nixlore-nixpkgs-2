From: =?utf-8?q?Batuhan_Apayd=C4=B1n?= <batuhan.apaydin@trendyol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apko: 0.7.3 -> 0.8.0
Date: Mon, 24 Apr 2023 20:12:03 +0000
Message-ID: <228007.patch.a90b20ae297c@nixpkgs.nixlore.dev>
In-Reply-To: <228007@nixpkgs.nixlore.dev>
References: <228007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228007/commits/a90b20ae297c7c701925f413549c50bb8ce7dc76
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Batuhan Apaydın <batuhan.apaydin@trendyol.com>
---
 pkgs/development/tools/apko/default.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/apko/default.nix b/pkgs/development/tools/apko/default.nix
index e67bba8ce41a..ecd45791e77b 100644
--- a/pkgs/development/tools/apko/default.nix
+++ b/pkgs/development/tools/apko/default.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "apko";
-  version = "0.7.3";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "chainguard-dev";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-K4uvE9t2Y4YiYhpSjg9LM4OBl8uvGskudWBdIE4+sNo=";
+    sha256 = "sha256-02W9YOnV/zXopH3C9UNKu5gepNVS2gzoGa10uaKYu94=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -24,7 +24,7 @@ buildGoModule rec {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  vendorSha256 = "sha256-jOXmmDlFtzUcG3CZn74TV1TTlWQMcruvN8qPqibjWjk=";
+  vendorSha256 = "sha256-h1uAAL3FBskx6Qv9E5WY+UPeXK49WW/hFoNN4QyKevU=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -42,11 +42,14 @@ buildGoModule rec {
   '';
 
   preCheck = ''
-    # requires network access to fetch alpine linux keyring
-    substituteInPlace pkg/apk/apk_unit_test.go \
-      --replace "TestInitKeyring" "SkipInitKeyring"
+    # disable tests that require network access
+    rm pkg/apk/impl/implementation_test.go
   '';
 
+  doCheck = true;
+
+  doInstallCheck = true;
+
   postInstall = ''
     installShellCompletion --cmd apko \
       --bash <($out/bin/apko completion bash) \
@@ -54,11 +57,12 @@ buildGoModule rec {
       --zsh <($out/bin/apko completion zsh)
   '';
 
-  doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
+
     $out/bin/apko --help
     $out/bin/apko version 2>&1 | grep "v${version}"
+
     runHook postInstallCheck
   '';
 
@@ -67,6 +71,6 @@ buildGoModule rec {
     changelog = "https://github.com/chainguard-dev/apko/blob/main/NEWS.md";
     description = "Build OCI images using APK directly without Dockerfile";
     license = licenses.asl20;
-    maintainers = with maintainers; [ jk ];
+    maintainers = with maintainers; [ jk developer-guy ];
   };
 }
