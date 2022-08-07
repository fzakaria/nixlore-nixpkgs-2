From: =?utf-8?q?fn_=E2=8C=83_=E2=8C=A5?= <70830482+FnControlOption@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micro: install icon
Date: Sun, 07 Aug 2022 15:13:31 +0000
Message-ID: <185567.patch.4bbeff40d384@nixpkgs.nixlore.dev>
In-Reply-To: <185567@nixpkgs.nixlore.dev>
References: <185567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185567/commits/4bbeff40d384435b4abc6a7570a467e94e11b14c
X-GitHub-Login: FnControlOption
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/micro/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/micro/default.nix b/pkgs/applications/editors/micro/default.nix
index bace622004a8..9fc80181533c 100644
--- a/pkgs/applications/editors/micro/default.nix
+++ b/pkgs/applications/editors/micro/default.nix
@@ -27,6 +27,7 @@ buildGoModule rec {
   postInstall = ''
     installManPage assets/packaging/micro.1
     install -Dt $out/share/applications assets/packaging/micro.desktop
+    install -Dm644 assets/micro-logo-mark.svg $out/share/icons/hicolor/scalable/apps/micro.svg
   '';
 
   passthru.tests.expect = callPackage ./test-with-expect.nix {};
