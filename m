From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] subversion: support cross compilation
Date: Thu, 13 Apr 2023 07:47:10 +0000
Message-ID: <225977.patch.d9d13d89811a@nixpkgs.nixlore.dev>
In-Reply-To: <225977@nixpkgs.nixlore.dev>
References: <225977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225977/commits/d9d13d89811a5f4c6e4728b87daa0d8dc722c0bf
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/subversion/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
index 25e3983c2b0a..6f03b139cf1b 100644
--- a/pkgs/applications/version-management/subversion/default.nix
+++ b/pkgs/applications/version-management/subversion/default.nix
@@ -61,6 +61,8 @@ let
       (lib.withFeatureAs httpSupport "serf" serf)
       "--with-zlib=${zlib.dev}"
       "--with-sqlite=${sqlite.dev}"
+      "--with-apr=${apr.dev}"
+      "--with-apr-util=${aprutil.dev}"
     ] ++ lib.optionals javahlBindings [
       "--enable-javahl"
       "--with-jdk=${jdk}"
