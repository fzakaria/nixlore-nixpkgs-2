From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] sccache: add versionCheckHook
Date: Fri, 11 Dec 2026 23:23:21 +0000
Message-ID: <601084.patch.33bf963c016b@nixpkgs.nixlore.dev>
In-Reply-To: <601084@nixpkgs.nixlore.dev>
References: <601084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601084/commits/33bf963c016b444ee41bba0eea6427cec3334b55
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/sc/sccache/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index 366d0f5e9130..f5d2e56eb515 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   openssl,
   zstd,
+  versionCheckHook,
   distributed ? false,
 }:
 
@@ -42,6 +43,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # pure environment, see https://github.com/mozilla/sccache/issues/460
   doCheck = false;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Ccache with Cloud Storage";
     mainProgram = "sccache";
