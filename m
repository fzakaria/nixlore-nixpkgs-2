From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nix: fix "common.sh: line 94: unshare: command not found"
Date: Sat, 27 Feb 2021 22:57:18 +0000
Message-ID: <114602.patch.4da5755bcfba@nixpkgs.nixlore.dev>
In-Reply-To: <114602@nixpkgs.nixlore.dev>
References: <114602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114602/commits/4da5755bcfbad9752ee839f2ca1ba48c6bf91fd8
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 50eb8d1a47e6..365e117f5ddd 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -10,7 +10,7 @@ let
 
 common =
   { lib, stdenv, perl, curl, bzip2, sqlite, openssl ? null, xz
-  , bash, coreutils, gzip, gnutar
+  , bash, coreutils, utillinux, gzip, gnutar
   , pkg-config, boehmgc, perlPackages, libsodium, brotli, boost, editline, nlohmann_json
   , autoreconfHook, autoconf-archive, bison, flex
   , jq, libarchive
@@ -40,7 +40,7 @@ common =
       outputs = [ "out" "dev" "man" "doc" ];
 
       nativeBuildInputs =
-        [ pkg-config ]
+        [ pkg-config utillinux ]
         ++ lib.optionals is24
           [ autoreconfHook
             autoconf-archive
