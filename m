From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] got: Apply Darwin specific patch only on Darwin
Date: Sun, 12 Mar 2023 20:29:13 +0000
Message-ID: <220891.patch.b9f3511139cf@nixpkgs.nixlore.dev>
In-Reply-To: <220891@nixpkgs.nixlore.dev>
References: <220891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220891/commits/b9f3511139cf68eac198634d63e44ab0b389c1d1
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/got/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
index 0974ad6e64a6..ed176a012fcb 100644
--- a/pkgs/applications/version-management/got/default.nix
+++ b/pkgs/applications/version-management/got/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     fgrep -Rl @HOST_FREEBSD_TRUE@ . | xargs sed -e 's,@HOST_FREEBSD_TRUE@,,' -i
   '';
 
-  patches = [ ./darwin.patch ];
+  patches = lib.optionals stdenv.isDarwin [ ./darwin.patch ];
 
   preBuild = lib.optionalString stdenv.isDarwin ''
     buildFlagsArray+=(CFLAGS="-DHAVE_STRLCPY=1 -DHAVE_STRLCAT=1 -DHAVE_STRNSTR=1 -DHAVE_STRMODE=1")
