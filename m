From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add mkEnabledOption
Date: Sun, 09 Aug 2020 02:04:01 +0000
Message-ID: <94983.patch.18b83c97cf06@nixpkgs.nixlore.dev>
In-Reply-To: <94983@nixpkgs.nixlore.dev>
References: <94983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94983/commits/18b83c97cf06cffa18cc531c196c9229f6ac0c94
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/options.nix b/lib/options.nix
index 38f4f1329f21..ba3ead655c61 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -69,6 +69,16 @@ rec {
     type = lib.types.bool;
   };
 
+  /* Like mkEnableOption but defaulting to true. */
+  mkEnabledOption =
+    # Name for the created option
+    name: mkOption {
+    default = true;
+    example = false;
+    description = "Whether to enable ${name}.";
+    type = lib.types.bool;
+  };
+
   /* This option accepts anything, but it does not produce any result.
 
      This is useful for sharing a module across different module sets
