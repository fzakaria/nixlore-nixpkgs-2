From: "Michael Raitza" <spacefrogg-devel@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fabs: Mark broken
Date: Wed, 31 May 2023 11:48:11 +0000
Message-ID: <235186.patch.dbb6ef64436e@nixpkgs.nixlore.dev>
In-Reply-To: <235186@nixpkgs.nixlore.dev>
References: <235186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235186/commits/dbb6ef64436e419831806e75de662f38bb334ac6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not compatible with SQLAlchemy >= 2.0.

(cherry picked from commit 44494cc49f9c2e03b400b2622596fe66cbde0473)
---
 pkgs/tools/backup/fabs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/backup/fabs/default.nix b/pkgs/tools/backup/fabs/default.nix
index 47e36b2139fa..f6e9ec291585 100644
--- a/pkgs/tools/backup/fabs/default.nix
+++ b/pkgs/tools/backup/fabs/default.nix
@@ -58,6 +58,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/openafs-contrib/fabs";
     license = with licenses; [ isc ];
     maintainers = with maintainers; [ spacefrogg ];
+    broken = lib.versionAtLeast python3.pkgs.sqlalchemy.version "2.0";
     badPlatforms = [
       "x86_64-darwin"
       "aarch64-darwin"
