From: "Fritz Otlinghaus" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: update zone file type
Date: Sun, 31 Jan 2021 14:00:30 +0000
Message-ID: <111470.patch.58ab3a324955@nixpkgs.nixlore.dev>
In-Reply-To: <111470@nixpkgs.nixlore.dev>
References: <111470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111470/commits/58ab3a3249555ce115b5c9d7eb25cd378719a89a
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index e1b997b6a868..e507e8ce9eeb 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -18,7 +18,7 @@ let
       type = types.bool;
     };
     file = mkOption {
-      type = types.str;
+      type = types.either types.str types.path;
       description = "Zone file resource records contain columns of data, separated by whitespace, that define the record.";
     };
     masters = mkOption {
