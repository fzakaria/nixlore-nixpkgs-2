From: "sandydoo" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/make-options-doc: improve CommonMark formatting
Date: Wed, 07 Dec 2022 14:23:56 +0000
Message-ID: <204996.patch.3564228a1087@nixpkgs.nixlore.dev>
In-Reply-To: <204996@nixpkgs.nixlore.dev>
References: <204996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204996/commits/3564228a10873061ee75d1278f3bc8c7ed1a1fa9
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Render the `type` attribute in a code block to match the rest of the
attributes.
---
 nixos/lib/make-options-doc/generateDoc.py | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/make-options-doc/generateDoc.py b/nixos/lib/make-options-doc/generateDoc.py
index dffa8cd61401..1fe4eb0253ad 100644
--- a/nixos/lib/make-options-doc/generateDoc.py
+++ b/nixos/lib/make-options-doc/generateDoc.py
@@ -40,9 +40,11 @@ def generate_commonmark(options):
         print(value['description'])
         print()
         if 'type' in value:
-            print('*_Type_*:')
+            print('*_Type_*')
+            print ('```')
             print(value['type'])
-            print()
+            print ('```')
+        print()
         print()
         if 'default' in value:
             print('*_Default_*')
