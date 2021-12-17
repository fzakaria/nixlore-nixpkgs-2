From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] flake.nix: Remove redundant module lambda
Date: Fri, 17 Dec 2021 12:24:07 +0000
Message-ID: <151082.patch.a2710255c988@nixpkgs.nixlore.dev>
In-Reply-To: <151082@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082/commits/a2710255c988de1f8ab17edea20f13f8b6c70efe
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/flake.nix b/flake.nix
index 01d52ae38624..bb76fae486d5 100644
--- a/flake.nix
+++ b/flake.nix
@@ -41,11 +41,11 @@
 
               in
               map addModuleDeclarationFile modules ++ [
-                ({ config, ... }: {
+                {
                   system.nixos.versionSuffix =
                     ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
                   system.nixos.revision = final.mkIf (self ? rev) self.rev;
-                })
+                }
               ];
           });
       });
