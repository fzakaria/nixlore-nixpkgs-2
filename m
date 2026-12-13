From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/80] infracost: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:25 +0000
Message-ID: <601985.patch.7aeaaee5ea55@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/7aeaaee5ea55be64755710083542d77524d4ae03
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infracost/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/in/infracost/package.nix b/pkgs/by-name/in/infracost/package.nix
index 79849628e72b..b48be83ded2c 100644
--- a/pkgs/by-name/in/infracost/package.nix
+++ b/pkgs/by-name/in/infracost/package.nix
@@ -28,6 +28,8 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  __darwinAllowLocalNetworking = true;
+
   preCheck = ''
     # Feed in all tests for testing
     # This is because subPackages above limits what is built to just what we
