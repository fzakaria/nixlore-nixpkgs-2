From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pkgs-lib: add libconfig output validation
Date: Mon, 02 Jan 2023 12:36:22 +0000
Message-ID: <208747.patch.28a27cd874a1@nixpkgs.nixlore.dev>
In-Reply-To: <208747@nixpkgs.nixlore.dev>
References: <208747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208747/commits/28a27cd874a18b5b5cc4a6c0feb00efad1733680
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index d143a9bda9ae..b80a216012a7 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -433,6 +433,36 @@ rec {
           };
         in valueType;
       generate = name: value:
-        pkgs.writeText name (lib.generators.toLibconfig { } value);
+        let
+          output = pkgs.writeText name (lib.generators.toLibconfig { } value);
+          validator = pkgs.runCommandCC "libconfig-validator" { buildInputs = [ pkgs.libconfig ]; } ''
+          $CC -lconfig -x c - -o "$out" <<EOF
+//    Copyright (C) 2005-2023  Mark A Lindner, ckie
+//    SPDX-License-Identifier: LGPL-2.1-or-later
+#include <stdio.h>
+#include <libconfig.h>
+int main(int argc, char **argv)
+{
+  config_t cfg;
+  config_init(&cfg);
+  if (argc != 1)
+  {
+     fprintf(stderr, "USAGE: validator <path-to-validate>");
+  }
+  if(! config_read_file(&cfg, argv[1]))
+  {
+    fprintf(stderr, "[libconfig] %s:%d - %s\n", config_error_file(&cfg),
+            config_error_line(&cfg), config_error_text(&cfg));
+    config_destroy(&cfg);
+    return 1;
+  }
+  printf("[libconfig] validation ok\n");
+}
+EOF
+        '';
+        in pkgs.runCommandLocal "validated-${name}" {} ''
+          ${validator} ${output}
+          cp ${output} "$out"
+        '';
     };
 }
