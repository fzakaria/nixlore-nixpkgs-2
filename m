From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sydbox: pass every makeFlags element to make
Date: Sun, 13 Dec 2026 05:18:15 +0000
Message-ID: <601694.patch.76a89168ab5c@nixpkgs.nixlore.dev>
In-Reply-To: <601694@nixpkgs.nixlore.dev>
References: <601694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601694/commits/76a89168ab5c3a7ccae9b077d4de22516240d451
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 1d8f45c70539..6a780e754ede 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -109,7 +109,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     mkdir -p $out/share/man/man{1,2,5,7}
 
-    make $makeFlags install-{man,vim}
+    make "''${makeFlags[@]}" install-{man,vim}
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
