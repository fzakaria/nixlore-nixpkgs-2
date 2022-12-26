From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 26 Dec 2022 05:05:58 +0000
Message-ID: <207796.patch.14d25dc0ef0c@nixpkgs.nixlore.dev>
In-Reply-To: <207796@nixpkgs.nixlore.dev>
References: <207796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207796/commits/14d25dc0ef0c418b7163ff9884861065e30c1c3c
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/forgejo/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
index 2d7a92c82ccd..2cc8bb3c816a 100644
--- a/pkgs/applications/version-management/forgejo/default.nix
+++ b/pkgs/applications/version-management/forgejo/default.nix
@@ -6,18 +6,19 @@ gitea.overrideAttrs (old: rec {
 
   src = fetchurl {
     name = "${pname}-src-${version}.tar.gz";
+    # see https://codeberg.org/forgejo/forgejo/releases
     url = "https://codeberg.org/attachments/976c426a-3e04-49ff-9762-47fab50624a3";
     hash = "sha256-kreBMHlMVB1UeG67zMbszGrgjaROateCRswH7GrKnEw=";
   };
 
-  postInstall = old.postInstall + ''
+  postInstall = old.postInstall or "" + ''
     mv $out/bin/{${old.pname},${pname}}
   '';
 
   meta = with lib; {
     description = "A self-hosted lightweight software forge";
     homepage = "https://forgejo.org";
-    changelog = "https://codeberg.org/${pname}/${pname}/releases/tag/v${version}";
+    changelog = "https://codeberg.org/forgejo/forgejo/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ urandom ];
   };
