From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitRepo: fix hash
Date: Wed, 02 Jun 2021 02:07:01 +0000
Message-ID: <125317.patch.64ae59a2ea6c@nixpkgs.nixlore.dev>
In-Reply-To: <125317@nixpkgs.nixlore.dev>
References: <125317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125317/commits/64ae59a2ea6c6704e061a45604f48da42162a282
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version was changed in a51efd1bb47a49f71654f213c46fa416b2d5716b,
which updated from 2.14.5 -> 2.15.3. However, the hash wasn't updated,
so it was wrong.
---
 pkgs/applications/version-management/git-repo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-repo/default.nix b/pkgs/applications/version-management/git-repo/default.nix
index 7b29e466160b..b973b8ee3d1f 100644
--- a/pkgs/applications/version-management/git-repo/default.nix
+++ b/pkgs/applications/version-management/git-repo/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     owner = "android";
     repo = "tools_repo";
     rev = "v${version}";
-    sha256 = "sha256-3FSkWpHda1jVhy/633B+ippWcbKd83IlQcJYS9Qx5wQ=";
+    sha256 = "sha256-SuHp6C5ueUErvRiWDQNEmCybFIa7Iu7C/FtnHys9XqU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
