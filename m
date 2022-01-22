From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libadwaita: propagate gtk4
Date: Sat, 22 Jan 2022 18:45:20 +0000
Message-ID: <156191.patch.2edc3d94f2cd@nixpkgs.nixlore.dev>
In-Reply-To: <156191@nixpkgs.nixlore.dev>
References: <156191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156191/commits/2edc3d94f2cdda9065602816fcbb9820612aa51a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be necessary for using gobject-introspection.
---
 pkgs/development/libraries/libadwaita/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libadwaita/default.nix b/pkgs/development/libraries/libadwaita/default.nix
index 6976f872b300..6a519841d70a 100644
--- a/pkgs/development/libraries/libadwaita/default.nix
+++ b/pkgs/development/libraries/libadwaita/default.nix
@@ -53,6 +53,9 @@ stdenv.mkDerivation rec {
   buildInputs = [
     fribidi
     gobject-introspection
+  ];
+
+  propagatedBuildInputs = [
     gtk4
   ];
 
