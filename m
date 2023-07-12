From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melange: init at 0.4.0
Date: Wed, 12 Jul 2023 13:12:56 +0000
Message-ID: <242630.r1526333586@nixpkgs.nixlore.dev>
In-Reply-To: <242630@nixpkgs.nixlore.dev>
References: <242630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242630#pullrequestreview-1526333586
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```patch
diff --git a/pkgs/development/tools/melange/default.nix b/pkgs/development/tools/melange/default.nix
index 492c3e249f5..709198ed589 100644
--- a/pkgs/development/tools/melange/default.nix
+++ b/pkgs/development/tools/melange/default.nix
@@ -19,22 +19,16 @@ buildGoModule rec {
     postFetch = ''
       cd "$out"
       git rev-parse HEAD > $out/COMMIT
-      # '0000-00-00T00:00:00Z'
-
-      DATE_FMT='+%Y-%m-%dT%H:%M:%SZ'
-      SOURCE_DATE_EPOCH=$(git log -1 --pretty=%ct)
-      if [ -n "$SOURCE_DATE_EPOCH" ]; then
-          BUILD_DATE=$(date -u -d "@$SOURCE_DATE_EPOCH" "$DATE_FMT" 2>/dev/null || date -u -r "$SOURCE_DATE_EPOCH" "$DATE_FMT" 2>/dev/null || date -u "$DATE_FMT")
-      else
-          BUILD_DATE=$(date "$DATE_FMT")
-      fi
-      echo "$BUILD_DATE" > $out/SOURCE_DATE_EPOCH
+      # in format of 0000-00-00T00:00:00Z
+      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
 
   vendorHash = "sha256-IkbXZu6iHRXjWFsLtRBDxwJio5sVVZvHylk1al0S+/c=";
 
+  subPackages = [ "." ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   ldflags = [
@@ -57,7 +51,9 @@ buildGoModule rec {
       --zsh <($out/bin/melange completion zsh)
   '';
 
+  doInstallCheck = true;
   installCheckPhase = ''
+    runHook preInstallCheck
 
     $out/bin/melange --help
     $out/bin/melange version 2>&1 | grep "v${version}"
@@ -67,7 +63,7 @@ buildGoModule rec {
 
   meta = with lib; {
     homepage = "https://github.com/chainguard-dev/melange";
-    changelog = "https://github.com/chainguard-dev/melange/blob/main/NEWS.md";
+    changelog = "https://github.com/chainguard-dev/melange/blob/${src.rev}/NEWS.md";
     description = "Build APKs from source code";
     license = licenses.asl20;
     maintainers = with maintainers; [ developer-guy ];
```
