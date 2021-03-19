From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] defaultGemConfig: fix zlib flags for nokogiri >= 1.11
Date: Fri, 19 Mar 2021 00:02:27 +0000
Message-ID: <116802.patch.0408b5f17c3c@nixpkgs.nixlore.dev>
In-Reply-To: <116802@nixpkgs.nixlore.dev>
References: <116802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116802/commits/0408b5f17c3c7148d7a8b77002fe1f58a6be8998
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is similar to commit abe3a1867df7484aba541a7a3a988aa11eb8d11d on
master, but only applies the changes to nokogiri >= 1.11 to prevent a
mass-rebuild.
---
 pkgs/development/ruby-modules/gem-config/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 9a1e4fd51677..d9ece64caedd 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -402,7 +402,12 @@ in
   nokogiri = attrs: {
     buildFlags = [
       "--use-system-libraries"
+    ] ++ lib.optionals (lib.versionAtLeast attrs.version "1.11") [
+      "--with-zlib-lib=${zlib.out}/lib"
+      "--with-zlib-include=${zlib.dev}/include"
+    ] ++ lib.optionals (lib.versionOlder attrs.version "1.11") [
       "--with-zlib-dir=${zlib.dev}"
+    ] ++ [
       "--with-xml2-lib=${libxml2.out}/lib"
       "--with-xml2-include=${libxml2.dev}/include/libxml2"
       "--with-xslt-lib=${libxslt.out}/lib"
