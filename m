From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] doggo: disable http3 test on darwin
Date: Sun, 13 Dec 2026 20:01:56 +0000
Message-ID: <601987.patch.504098dbed89@nixpkgs.nixlore.dev>
In-Reply-To: <601987@nixpkgs.nixlore.dev>
References: <601987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601987/commits/504098dbed8954c62a86b1b56939978a6e1eba61
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doggo/package.nix | 97 +++++++++++++++++--------------
 1 file changed, 53 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/do/doggo/package.nix b/pkgs/by-name/do/doggo/package.nix
index 3bb8b771f59f..351c9c0f028a 100644
--- a/pkgs/by-name/do/doggo/package.nix
+++ b/pkgs/by-name/do/doggo/package.nix
@@ -7,49 +7,58 @@
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
-  pname = "doggo";
-  version = "1.4.2";
-
-  src = fetchFromGitHub {
-    owner = "mr-karan";
-    repo = "doggo";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ar/0Q54PutWdtqqNDP2rS3zfqBT36UmfcFQM8AU1yu0=";
-  };
-
-  vendorHash = "sha256-syOzmcvAvcQ81emSMdYhDWajMnci4Hd/18s/I7rDNc8=";
-  nativeBuildInputs = [ installShellFiles ];
-  subPackages = [ "cmd/doggo" ];
-
-  ldflags = [
-    "-s"
-    "-X main.buildVersion=v${finalAttrs.version}"
-  ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd doggo \
-      --bash <($out/bin/doggo completions bash) \
-      --fish <($out/bin/doggo completions fish) \
-      --zsh <($out/bin/doggo completions zsh)
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = {
-    homepage = "https://github.com/mr-karan/doggo";
-    description = "Command-line DNS Client for Humans. Written in Golang";
-    mainProgram = "doggo";
-    longDescription = ''
-      doggo is a modern command-line DNS client (like dig) written in Golang.
-      It outputs information in a neat concise manner and supports protocols like DoH, DoT, DoQ, and DNSCrypt as well
+buildGoModule (
+  finalAttrs:
+  {
+    pname = "doggo";
+    version = "1.4.2";
+
+    src = fetchFromGitHub {
+      owner = "mr-karan";
+      repo = "doggo";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-ar/0Q54PutWdtqqNDP2rS3zfqBT36UmfcFQM8AU1yu0=";
+    };
+
+    vendorHash = "sha256-syOzmcvAvcQ81emSMdYhDWajMnci4Hd/18s/I7rDNc8=";
+    nativeBuildInputs = [ installShellFiles ];
+    subPackages = [ "cmd/doggo" ];
+
+    ldflags = [
+      "-s"
+      "-X main.buildVersion=v${finalAttrs.version}"
+    ];
+
+    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd doggo \
+        --bash <($out/bin/doggo completions bash) \
+        --fish <($out/bin/doggo completions fish) \
+        --zsh <($out/bin/doggo completions zsh)
     '';
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      georgesalkhouri
-      ma27
+
+    passthru.updateScript = nix-update-script { };
+
+    __darwinAllowLocalNetworking = true;
+
+    meta = {
+      homepage = "https://github.com/mr-karan/doggo";
+      description = "Command-line DNS Client for Humans. Written in Golang";
+      mainProgram = "doggo";
+      longDescription = ''
+        doggo is a modern command-line DNS client (like dig) written in Golang.
+        It outputs information in a neat concise manner and supports protocols like DoH, DoT, DoQ, and DNSCrypt as well
+      '';
+      license = lib.licenses.gpl3Only;
+      maintainers = with lib.maintainers; [
+        georgesalkhouri
+        ma27
+      ];
+    };
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    checkFlags = [
+      # QUIC over loopback is denied by the sandbox
+      "-skip=^TestCLIUsesHTTP3ForDOH$"
     ];
-  };
-})
+  }
+)
