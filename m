From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] lib/modules: colored warnings for obsolete options
Date: Sat, 22 Jul 2023 20:41:24 +0000
Message-ID: <244907.patch.8360555a936b@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907/commits/8360555a936bec2dad9e7e79c577d8fba02bcf82
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When an option was used with a mkRenamedOptionModule, the warning was not red.

This uses `lib.warn` instead of a manual `builtins.trace`.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 0c484fa684aa..83391ae8a710 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1121,7 +1121,7 @@ let
     inherit from to;
     visible = false;
     warn = true;
-    use = builtins.trace "Obsolete option `${showOption from}' is used. It was renamed to `${showOption to}'.";
+    use = lib.warn "Obsolete option `${showOption from}' is used. It was renamed to `${showOption to}'.";
   };
 
   mkRenamedOptionModuleWith = {
