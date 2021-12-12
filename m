From: "Jorge Acereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] code-browser: ensure only one backend is enabled
Date: Sun, 12 Dec 2021 13:27:04 +0000
Message-ID: <150424.patch.3a4bb069a0c4@nixpkgs.nixlore.dev>
In-Reply-To: <150424@nixpkgs.nixlore.dev>
References: <150424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150424/commits/3a4bb069a0c4f7e6447f4db538daea3393ff5503
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/code-browser/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/code-browser/default.nix b/pkgs/applications/editors/code-browser/default.nix
index b9f9ce1608a1..0efdae2ea65d 100644
--- a/pkgs/applications/editors/code-browser/default.nix
+++ b/pkgs/applications/editors/code-browser/default.nix
@@ -8,6 +8,8 @@
 , withGtk3 ? false, gtk3
 , mkDerivation ? stdenv.mkDerivation
 }:
+let onlyOneEnabled = xs: 1 == builtins.length (builtins.filter lib.id xs);
+in assert onlyOneEnabled [ withQt withGtk2 withGtk3 ];
 mkDerivation rec {
   pname = "code-browser";
   version = "8.0";
