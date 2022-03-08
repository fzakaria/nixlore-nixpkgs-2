From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/matrix-synapse: drop webclient references, removed in 1.53.0
Date: Tue, 08 Mar 2022 16:45:15 +0000
Message-ID: <163350.patch.5de3fc92f68b@nixpkgs.nixlore.dev>
In-Reply-To: <163350@nixpkgs.nixlore.dev>
References: <163350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163350/commits/5de3fc92f68b4a6dd26cae868bda0c60e60c6abc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/matrix-synapse.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index fb8cadd6e81d..3a4bf4664f0e 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -292,7 +292,7 @@ in {
                     description = ''
                       List of resources to host on this listener.
                     '';
-                    example = ["client" "webclient" "federation"];
+                    example = ["client" "federation"];
                   };
                   compress = mkOption {
                     type = types.bool;
@@ -317,7 +317,7 @@ in {
           tls = true;
           x_forwarded = false;
           resources = [
-            { names = ["client" "webclient"]; compress = true; }
+            { names = ["client" ]; compress = true; }
             { names = ["federation"]; compress = false; }
           ];
         }];
