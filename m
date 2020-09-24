From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! revert to 20.03/20.09 default behavior
Date: Thu, 24 Sep 2020 14:08:21 +0000
Message-ID: <98655.patch.64ec8409f98b@nixpkgs.nixlore.dev>
In-Reply-To: <98655@nixpkgs.nixlore.dev>
References: <98655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98655/commits/64ec8409f98bebbaf0b5cae503fcccfe8c2eada3
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 614f0aebd4b0..f36a48702399 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -529,12 +529,16 @@ in
 
             pkgs = mkOption {
               type = types.nullOr types.attrs;
-              default = pkgs;
-              defaultText = "pkgs";
-              example = literalExample "null";
+              default = null;
+              example = literalExample "pkgs";
               description = ''
                 The nixpkgs to use for the container.
-                When <literal>null</literal>, the pkgs are set by the container <option>config</option>.
+                When <literal>null</literal>, the pkgs are set by the container <option>config</option>
+                through the <option>nixpkgs</option> option.
+                Otherwise, option <option>nixpkgs</option> from the container config is ignored.
+
+                Set this option to <literal>pkgs</literal> to speed up container evaluation by reusing
+                the system pkgs.
               '';
             };
 
