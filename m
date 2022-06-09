From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] flake.lib.nixosSystem: Allow nixpkgs.system to be set instead
Date: Thu, 09 Jun 2022 10:01:00 +0000
Message-ID: <177012.patch.62314ccc1768@nixpkgs.nixlore.dev>
In-Reply-To: <177012@nixpkgs.nixlore.dev>
References: <177012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177012/commits/62314ccc17684bcc9310f3b380cffe15bae177d6
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/flake.nix b/flake.nix
index 8c0403adc4a3..f78c75128731 100644
--- a/flake.nix
+++ b/flake.nix
@@ -26,6 +26,11 @@
                 ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
               system.nixos.revision = final.mkIf (self ? rev) self.rev;
             } ];
+          } // lib.optionalAttrs (! args?system) {
+            # Allow system to be set modularly in nixpkgs.system.
+            # We set it to null, to remove the "legacy" entrypoint's
+            # non-hermetic default.
+            system = null;
           });
       });
 
