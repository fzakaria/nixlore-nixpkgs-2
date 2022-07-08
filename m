From: "Et7f3" <elie.brami@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mongodb: asio-no-experimental-string-view.patch is no longer required on darwin
Date: Fri, 08 Jul 2022 04:12:27 +0000
Message-ID: <180620.patch.2a7c1ea47792@nixpkgs.nixlore.dev>
In-Reply-To: <180620@nixpkgs.nixlore.dev>
References: <180620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180620/commits/2a7c1ea47792b28963e9bacb44f290066eed2a43
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/v3_6.nix | 1 -
 pkgs/servers/nosql/mongodb/v4_0.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/v3_6.nix b/pkgs/servers/nosql/mongodb/v3_6.nix
index 08dfc45ead1e..9a6379fac440 100644
--- a/pkgs/servers/nosql/mongodb/v3_6.nix
+++ b/pkgs/servers/nosql/mongodb/v3_6.nix
@@ -13,7 +13,6 @@ in buildMongoDB {
   sha256 = "sha256-EJpIerW4zcGJvHfqJ65fG8yNsLRlUnRkvYfC+jkoFJ4=";
   patches = [ ./forget-build-dependencies.patch ]
     ++ lib.optionals stdenv.isDarwin [
-      ./asio-no-experimental-string-view.patch
       (fetchpatch {
         name = "fix double link of isNamedError.";
         url = "https://github.com/mongodb/mongo/commit/9c6751b9765d269b667324bb2efe1ca76a916d20.patch";
diff --git a/pkgs/servers/nosql/mongodb/v4_0.nix b/pkgs/servers/nosql/mongodb/v4_0.nix
index a77d5fee2f29..1235123c94a2 100644
--- a/pkgs/servers/nosql/mongodb/v4_0.nix
+++ b/pkgs/servers/nosql/mongodb/v4_0.nix
@@ -22,7 +22,6 @@ in buildMongoDB {
     })
   ]
     ++ lib.optionals stdenv.isDarwin [
-      ./asio-no-experimental-string-view.patch
       (fetchpatch {
         name = "fix double link of isNamedError.";
         url = "https://github.com/mongodb/mongo/commit/9c6751b9765d269b667324bb2efe1ca76a916d20.patch";
