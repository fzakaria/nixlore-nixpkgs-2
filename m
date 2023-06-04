From: "Jason Woofenden" <jason@jasonwoof.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] environment.shellAliases: document default
Date: Sun, 04 Jun 2023 00:19:59 +0000
Message-ID: <235865.patch.53dec9f0a89f@nixpkgs.nixlore.dev>
In-Reply-To: <235865@nixpkgs.nixlore.dev>
References: <235865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235865/commits/53dec9f0a89fb4a5c4ec09ce84faa9ab462fb3b8
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index bc6583442edf..f8076168ef85 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -115,6 +115,11 @@ in
         aliases are added to all users' shells.
         Aliases mapped to `null` are ignored.
       '';
+      default = {
+        ls = "ls --color=tty";
+        ll = "ls -l";
+        l  = "ls -alh";
+      };
       type = with types; attrsOf (nullOr (either str path));
     };
 
