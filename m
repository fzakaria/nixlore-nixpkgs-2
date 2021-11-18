From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mercurial: disable check phase on Darwin
Date: Thu, 18 Nov 2021 00:34:00 +0000
Message-ID: <146451.patch.3d869b89b0ed@nixpkgs.nixlore.dev>
In-Reply-To: <146451@nixpkgs.nixlore.dev>
References: <146451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146451/commits/3d869b89b0ed87520d7c925ae63d1e0e0929fd3c
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests seem to be unstable in the Darwin env.
---
 pkgs/applications/version-management/mercurial/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index ee86cbda6d89..b0d7c26abdd6 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -62,7 +62,7 @@ let
     makeFlags = [ "PREFIX=$(out)" ]
       ++ lib.optional rustSupport "PURE=--rust";
 
-    doCheck = true;
+    doCheck = stdenv.isLinux;  # tests seem unstable on Darwin
     checkInputs = [
       unzip
       which
