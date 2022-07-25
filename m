From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upterm: fix cross compiling
Date: Mon, 25 Jul 2022 05:48:31 +0000
Message-ID: <182782.patch.939efa952437@nixpkgs.nixlore.dev>
In-Reply-To: <182782@nixpkgs.nixlore.dev>
References: <182782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182782/commits/939efa952437e002441f6e626af8ef8a2e3ba805
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/upterm/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/upterm/default.nix b/pkgs/tools/misc/upterm/default.nix
index 0dc0886b57dc..cfe1c570c765 100644
--- a/pkgs/tools/misc/upterm/default.nix
+++ b/pkgs/tools/misc/upterm/default.nix
@@ -18,11 +18,13 @@ buildGoModule rec {
 
   vendorSha256 = null;
 
+  subPackages = [ "cmd/upterm" "cmd/uptermd" ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
-    $out/bin/gendoc
-    rm $out/bin/gendoc
+    # force go to build for build arch rather than host arch during cross-compiling
+    CGO_ENABLED=0 GOOS= GOARCH= go run cmd/gendoc/main.go
     installManPage etc/man/man*/*
     installShellCompletion --bash --name upterm.bash etc/completion/upterm.bash_completion.sh
     installShellCompletion --zsh --name _upterm etc/completion/upterm.zsh_completion
