From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/activation: expose activation scripts
Date: Sun, 01 Nov 2020 05:22:49 +0000
Message-ID: <102320.patch.ca667d640733@nixpkgs.nixlore.dev>
In-Reply-To: <102320@nixpkgs.nixlore.dev>
References: <102320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102320/commits/ca667d640733248542f53482434404f87de670ab
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/activation-script.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index ddfd1af4a319..a05bdf58435d 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -64,7 +64,7 @@ in
 
       type = types.attrsOf types.unspecified; # FIXME
 
-      apply = set: {
+      apply = set: set // {
         script =
           ''
             #! ${pkgs.runtimeShell}
@@ -127,7 +127,7 @@ in
 
       type = types.attrsOf types.unspecified;
 
-      apply = set: {
+      apply = set: set // {
         script = ''
           unset PATH
           for i in ${toString path}; do
