From: "Mika Tammi" <mika.tammi@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqmi: fix cross-compile
Date: Sat, 15 Apr 2023 21:08:12 +0000
Message-ID: <226350.patch.4f79953052af@nixpkgs.nixlore.dev>
In-Reply-To: <226350@nixpkgs.nixlore.dev>
References: <226350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226350/commits/4f79953052af92cd0140804f992b5ba45aea8e0f
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mika Tammi <mika.tammi@unikie.com>
---
 pkgs/development/libraries/libqmi/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libqmi/default.nix b/pkgs/development/libraries/libqmi/default.nix
index 05a44980f83c..61a1fde5da26 100644
--- a/pkgs/development/libraries/libqmi/default.nix
+++ b/pkgs/development/libraries/libqmi/default.nix
@@ -22,7 +22,10 @@ stdenv.mkDerivation rec {
   pname = "libqmi";
   version = "1.32.2";
 
-  outputs = [ "out" "dev" "devdoc" ];
+  outputs = [ "out" "dev"
+  ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
+    "devdoc"
+  ];
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
