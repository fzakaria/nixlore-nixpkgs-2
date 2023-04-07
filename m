From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] libjcat: support cross compilation
Date: Fri, 07 Apr 2023 04:47:03 +0000
Message-ID: <225103.patch.4e7d68aa63f8@nixpkgs.nixlore.dev>
In-Reply-To: <225103@nixpkgs.nixlore.dev>
References: <225103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225103/commits/4e7d68aa63f809edcf589081d9a18693597b38b2
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnutls' certtool binary is required by libjcat during build (`data/tests/meson.build`),
and gnutls is linked into the libjcat.so target,
hence it appears in both nativeBuildInputs and buildInputs.
---
 pkgs/development/libraries/libjcat/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libjcat/default.nix b/pkgs/development/libraries/libjcat/default.nix
index 8c052b5ce80c..65ea75f2faaa 100644
--- a/pkgs/development/libraries/libjcat/default.nix
+++ b/pkgs/development/libraries/libjcat/default.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
     docbook-xsl-nons
     gobject-introspection
     vala
+    gnutls
     gtk-doc
     python3
   ];
