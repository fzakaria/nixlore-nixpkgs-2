From: "Taeer Bar-Yam" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add defaultText
Date: Tue, 18 Jan 2022 20:22:30 +0000
Message-ID: <155517.patch.552b80dc51d4@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517/commits/552b80dc51d4c9ad383f95a01ff18ad02134bb79
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>
---
 nixos/modules/programs/ssh.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index f2d02362a0a8..b31fce915240 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -142,7 +142,7 @@ in
 
       knownHosts = mkOption {
         default = {};
-        type = types.attrsOf (types.submodule ({ name, config, ... }: {
+        type = types.attrsOf (types.submodule ({ name, config, options, ... }: {
           options = {
             certAuthority = mkOption {
               type = types.bool;
@@ -155,6 +155,7 @@ in
             hostNames = mkOption {
               type = types.listOf types.str;
               default = [ name ] ++ config.extraHostNames;
+              defaultText = literalExpression "[ ${name} ] ++ config.${options.extraHostNames}";
               description = ''
                 DEPRECATED, please use <literal>extraHostNames</literal>.
                 A list of host names and/or IP numbers used for accessing
