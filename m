From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] librest_1_0: enable debug info
Date: Sun, 25 Dec 2022 19:14:57 +0000
Message-ID: <207715.patch.a9f02a84d8d5@nixpkgs.nixlore.dev>
In-Reply-To: <207715@nixpkgs.nixlore.dev>
References: <207715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207715/commits/a9f02a84d8d517832359da1f7e73053b2eebabbf
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a bit crash prone.
---
 pkgs/development/libraries/librest/1.0.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/librest/1.0.nix b/pkgs/development/libraries/librest/1.0.nix
index cbd525d40b0e..130d6944e92b 100644
--- a/pkgs/development/libraries/librest/1.0.nix
+++ b/pkgs/development/libraries/librest/1.0.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation rec {
     moveToOutput "share/doc" "$devdoc"
   '';
 
+  separateDebugInfo = true;
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
