From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] wstunnel: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:07:07 +0000
Message-ID: <601988.patch.786d2373f00d@nixpkgs.nixlore.dev>
In-Reply-To: <601988@nixpkgs.nixlore.dev>
References: <601988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601988/commits/786d2373f00d0946cd223fc8a53899c654906d4e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wstunnel/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
index 1845cf99da0d..4c11be5f2921 100644
--- a/pkgs/by-name/ws/wstunnel/package.nix
+++ b/pkgs/by-name/ws/wstunnel/package.nix
@@ -31,6 +31,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     versionCheckHook
   ];
   buildInputs = [ aws-lc ];
+
+  __darwinAllowLocalNetworking = true;
+
   doInstallCheck = true;
 
   checkFlags = [
