From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/80] prometheus-mysqld-exporter: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:48 +0000
Message-ID: <601985.patch.1699e61c81b5@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/1699e61c81b5c966ed9b6a34ade969eee8b0a2c9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix b/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
index 4c554aa7bce1..223d48b95c49 100644
--- a/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
@@ -31,6 +31,8 @@ buildGoModule (finalAttrs: {
       "-X ${t}.BuildDate=unknown"
     ];
 
+  __darwinAllowLocalNetworking = true;
+
   # skips tests with external dependencies, e.g. on mysqld
   checkFlags = [
     "-short"
