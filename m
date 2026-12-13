From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] ncps: allow local networking and disable dialer timeout test on darwin
Date: Sun, 13 Dec 2026 20:01:57 +0000
Message-ID: <601987.patch.531af349d116@nixpkgs.nixlore.dev>
In-Reply-To: <601987@nixpkgs.nixlore.dev>
References: <601987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601987/commits/531af349d11688c69bbc5a35c054801b65e8e7a2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncps/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index cc085fd71b05..7baa6d0c6d7a 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   nix-update-script,
   nixosTests,
+  stdenv,
   xz,
 }:
 
@@ -47,9 +48,17 @@ buildGoModule (finalAttrs: {
     wrapProgram $out/bin/ncps --set XZ_BINARY_PATH ${lib.getExe' xz "xz"}
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
 
-  checkFlags = [ "-race" ];
+  checkFlags = [
+    "-race"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Dialing an unreachable address fails at once instead of timing out
+    "-skip=^TestNewWithOptions/DialerTimeout_fires_on_unreachable_host$"
+  ];
 
   passthru = {
     tests = {
