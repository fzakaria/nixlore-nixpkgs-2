From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/73] sourcehut.pagessrht: remove merged patch
Date: Sat, 14 Aug 2021 11:10:48 +0000
Message-ID: <133984.patch.4a33e260795e@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984/commits/4a33e260795ea5b8923e529e0ed36bda8b6eba50
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...pages-fix-syntax-error-in-schema.sql.patch | 27 -------------------
 .../version-management/sourcehut/pages.nix    |  7 +----
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/applications/version-management/sourcehut/pages-fix-syntax-error-in-schema.sql.patch

diff --git a/pkgs/applications/version-management/sourcehut/pages-fix-syntax-error-in-schema.sql.patch b/pkgs/applications/version-management/sourcehut/pages-fix-syntax-error-in-schema.sql.patch
deleted file mode 100644
index 9b3f6fbc6fb6..000000000000
--- a/pkgs/applications/version-management/sourcehut/pages-fix-syntax-error-in-schema.sql.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 3df160ad289b25574322f587095d00d6641f057c Mon Sep 17 00:00:00 2001
-From: Juan Picca <juan.picca@jumapico.uy>
-Date: Wed, 21 Jul 2021 08:26:56 -0300
-Subject: [PATCH] Fix syntax error in schema.sql
-
----
- schema.sql | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/schema.sql b/schema.sql
-index 168377f..2e473ea 100644
---- a/schema.sql
-+++ b/schema.sql
-@@ -28,8 +28,8 @@ CREATE TABLE sites (
- 	user_id integer NOT NULL references "user"(id),
- 	domain varchar NOT NULL,
- 	protocol protocol NOT NULL,
--	version varchar NOT NULL
--	UNIQUE (domain, protocol),
-+	version varchar NOT NULL,
-+	UNIQUE (domain, protocol)
- );
- 
- COMMIT;
--- 
-2.32.0
-
diff --git a/pkgs/applications/version-management/sourcehut/pages.nix b/pkgs/applications/version-management/sourcehut/pages.nix
index 1fcfac6f6d69..4a3d9f8c7d03 100644
--- a/pkgs/applications/version-management/sourcehut/pages.nix
+++ b/pkgs/applications/version-management/sourcehut/pages.nix
@@ -16,12 +16,7 @@ in
 buildGoModule {
   inherit src version;
   pname = "pagessrht";
-  vendorSha256 = "sha256-xOd9i+PNlLxZrw/+z/C9V+AbOLEociW2YHY+x1K+mJI=";
-
-  patches = [
-    # Upstream after 0.4.8
-    ./pages-fix-syntax-error-in-schema.sql.patch
-  ];
+  vendorSha256 = "sha256-YFRBoflFy48ipTvXdZ4qPSEgTIYvm4752JRZSzRG++U=";
 
   postInstall = ''
     mkdir -p $out/share/sql/
