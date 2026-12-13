From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] lazysql: patch modernc netdb on darwin
Date: Sun, 13 Dec 2026 20:01:58 +0000
Message-ID: <601987.patch.740bd2ef5cb9@nixpkgs.nixlore.dev>
In-Reply-To: <601987@nixpkgs.nixlore.dev>
References: <601987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601987/commits/740bd2ef5cb98fdd6a29042f554be3c0dce50645
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazysql/package.nix | 84 ++++++++++++++++-------------
 1 file changed, 47 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/la/lazysql/package.nix b/pkgs/by-name/la/lazysql/package.nix
index 2a195c69378f..2c828692fbf5 100644
--- a/pkgs/by-name/la/lazysql/package.nix
+++ b/pkgs/by-name/la/lazysql/package.nix
@@ -8,40 +8,50 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildGoModule (finalAttrs: {
-  pname = "lazysql";
-  version = "0.7.0";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "jorgerojas26";
-    repo = "lazysql";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-s22JHYS8H1KQb54mExJlh1yrADcgLohf5/xeevnrxAo=";
-  };
-
-  vendorHash = "sha256-dhQRURBA8WzA0uweIWcS/x9edClGatbMCcOn55xlF2w=";
-
-  ldflags = [
-    "-X main.version=${finalAttrs.version}"
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libx11 ];
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-    writableTmpDirAsHomeHook
-  ];
-  versionCheckKeepEnvironment = [ "HOME" ];
-  doInstallCheck = true;
-
-  meta = {
-    description = "Cross-platform TUI database management tool written in Go";
-    homepage = "https://github.com/jorgerojas26/lazysql";
-    changelog = "https://github.com/jorgerojas26/lazysql/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kamadorueda ];
-    mainProgram = "lazysql";
-  };
-})
+buildGoModule (
+  finalAttrs:
+  {
+    pname = "lazysql";
+    version = "0.7.0";
+
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "jorgerojas26";
+      repo = "lazysql";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-s22JHYS8H1KQb54mExJlh1yrADcgLohf5/xeevnrxAo=";
+    };
+
+    vendorHash = "sha256-dhQRURBA8WzA0uweIWcS/x9edClGatbMCcOn55xlF2w=";
+
+    ldflags = [
+      "-X main.version=${finalAttrs.version}"
+    ];
+
+    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libx11 ];
+
+    nativeInstallCheckInputs = [
+      versionCheckHook
+      writableTmpDirAsHomeHook
+    ];
+    versionCheckKeepEnvironment = [ "HOME" ];
+    doInstallCheck = true;
+
+    meta = {
+      description = "Cross-platform TUI database management tool written in Go";
+      homepage = "https://github.com/jorgerojas26/lazysql";
+      changelog = "https://github.com/jorgerojas26/lazysql/releases/tag/${finalAttrs.src.tag}";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ kamadorueda ];
+      mainProgram = "lazysql";
+    };
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # modernc.org/libc panics when /etc/protocols exists but is not readable
+    preBuild = ''
+      substituteInPlace vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go \
+        --replace-fail '!os.IsNotExist(err)' '!os.IsNotExist(err) && !os.IsPermission(err)'
+    '';
+  }
+)
