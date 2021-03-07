From: =?utf-8?q?Jakub_K=C4=85dzio=C5=82ka?= <kuba@kadziolka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] isabelle: add perl to PATH
Date: Sun, 07 Mar 2021 15:48:41 +0000
Message-ID: <115339.patch.8af9a96305e6@nixpkgs.nixlore.dev>
In-Reply-To: <115339@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339/commits/8af9a96305e635c91cb8070f56afda867d1c146a
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes 'isabelle getenv' work, as well as fixes an issue with
directory creation on first run of Isabelle.
---
 pkgs/applications/science/logic/isabelle/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
index 24d4fe6bda51..fcbe62d500ad 100644
--- a/pkgs/applications/science/logic/isabelle/default.nix
+++ b/pkgs/applications/science/logic/isabelle/default.nix
@@ -79,6 +79,8 @@ stdenv.mkDerivation rec {
     substituteInPlace lib/Tools/env \
       --replace /usr/bin/env ${coreutils}/bin/env
 
+    echo 'PATH="${perl}/bin:$PATH"' >> etc/settings
+
     rm -rf lib/classes heaps
     '');
 
