From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorriso: fix build on darwin
Date: Mon, 12 Jun 2023 14:45:44 +0000
Message-ID: <237368.patch.e2432e9abfb6@nixpkgs.nixlore.dev>
In-Reply-To: <237368@nixpkgs.nixlore.dev>
References: <237368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237368/commits/e2432e9abfb67bc41fc375c1cdc024c5f428fa0d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/xorriso/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/cd-dvd/xorriso/default.nix b/pkgs/tools/cd-dvd/xorriso/default.nix
index 6b9dff847fac..84b2bee78a20 100644
--- a/pkgs/tools/cd-dvd/xorriso/default.nix
+++ b/pkgs/tools/cd-dvd/xorriso/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ libcdio zlib bzip2 readline libiconv ]
     ++ lib.optionals stdenv.isLinux [ acl attr ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-include unistd.h";
+
   meta = with lib; {
     description = "ISO 9660 Rock Ridge file system manipulator";
 
