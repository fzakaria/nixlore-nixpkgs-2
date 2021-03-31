From: "Henry Mortimer" <henry@morti.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pass-import: use magic instead of filemagic
Date: Wed, 31 Mar 2021 13:37:29 +0000
Message-ID: <118143.patch.21980dd43926@nixpkgs.nixlore.dev>
In-Reply-To: <118143@nixpkgs.nixlore.dev>
References: <118143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118143/commits/21980dd439266591d5a5e7b8a52369a2077d2699
X-GitHub-Login: hennersz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pass import needs magic to determine file types
the current python dependency used is
https://github.com/aliles/filemagic. This is very outdated and when
running the import plugin we get an error "AttributeError: module
'magic' has no attribute 'from_buffer'"
Pass import actually specifies this: https://github.com/file/file as the
required dependency. Using these python bindings fixes the error
---
 pkgs/tools/security/pass/extensions/import.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pass/extensions/import.nix b/pkgs/tools/security/pass/extensions/import.nix
index 11b4eecd14d9..fdaaeb10e39b 100644
--- a/pkgs/tools/security/pass/extensions/import.nix
+++ b/pkgs/tools/security/pass/extensions/import.nix
@@ -6,7 +6,7 @@ let
     p.setuptools
     p.pyaml
     p.pykeepass
-    p.filemagic
+    p.magic
     p.cryptography
     p.secretstorage
   ]);
