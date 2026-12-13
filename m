From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] domain-check: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:07:00 +0000
Message-ID: <601988.patch.67ddba33ef84@nixpkgs.nixlore.dev>
In-Reply-To: <601988@nixpkgs.nixlore.dev>
References: <601988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601988/commits/67ddba33ef8446a844dd60e19e7a495d471f9d63
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/domain-check/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/domain-check/package.nix b/pkgs/by-name/do/domain-check/package.nix
index 5d25e82668f3..efb54b89a139 100644
--- a/pkgs/by-name/do/domain-check/package.nix
+++ b/pkgs/by-name/do/domain-check/package.nix
@@ -20,6 +20,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-eoSxZa7GS8nSzDVLwP6b/Dd0ZSWwme9iXPj/kUOZnk4=";
 
+  __darwinAllowLocalNetworking = true;
+
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   checkFlags = [
