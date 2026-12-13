From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] lazysql: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:02:00 +0000
Message-ID: <601987.patch.03fd3726f901@nixpkgs.nixlore.dev>
In-Reply-To: <601987@nixpkgs.nixlore.dev>
References: <601987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601987/commits/03fd3726f90169c900a4145db4467092d4fd697b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazysql/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/lazysql/package.nix b/pkgs/by-name/la/lazysql/package.nix
index 2c828692fbf5..2af40d5f49d3 100644
--- a/pkgs/by-name/la/lazysql/package.nix
+++ b/pkgs/by-name/la/lazysql/package.nix
@@ -38,6 +38,8 @@ buildGoModule (
     versionCheckKeepEnvironment = [ "HOME" ];
     doInstallCheck = true;
 
+    __darwinAllowLocalNetworking = true;
+
     meta = {
       description = "Cross-platform TUI database management tool written in Go";
       homepage = "https://github.com/jorgerojas26/lazysql";
