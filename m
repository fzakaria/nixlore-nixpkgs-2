From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: allow optional module args
Date: Wed, 28 Jun 2023 23:17:14 +0000
Message-ID: <240436.patch.9e93bfebaca1@nixpkgs.nixlore.dev>
In-Reply-To: <240436@nixpkgs.nixlore.dev>
References: <240436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240436/commits/9e93bfebaca1ab149970b10f3e7ba2f12904f97f
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've expected this to work, but it didn't, so hopefully others won't run
into the same issue now.
---
 lib/modules.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 0bedd28e877e..bd6059fff2d7 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -501,10 +501,11 @@ let
       # not their values.  The values are forwarding the result of the
       # evaluation of the option.
       context = name: ''while evaluating the module argument `${name}' in "${key}":'';
-      extraArgs = builtins.mapAttrs (name: _:
-        builtins.addErrorContext (context name)
-          (args.${name} or config._module.args.${name})
-      ) (lib.functionArgs f);
+      extraArgs = zipAttrsWith (_: builtins.head) (mapAttrsToList (name: optional:
+        optionalAttrs (!optional || args?${name} || config._module.args?${name}) {
+          ${name} = builtins.addErrorContext (context name) (args.${name} or config._module.args.${name});
+        }
+      ) (lib.functionArgs f));
 
       # Note: we append in the opposite order such that we can add an error
       # context on the explicit arguments of "args" too. This update
