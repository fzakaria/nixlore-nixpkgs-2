From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] weblate: remove outdated poetry overrides
Date: Fri, 22 Apr 2022 14:03:20 +0000
Message-ID: <169797.patch.7b1a4e726b71@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797/commits/7b1a4e726b7124e566e3144eb6835ada3405dfd1
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/weblate/default.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/web-apps/weblate/default.nix b/pkgs/servers/web-apps/weblate/default.nix
index ecfebdf9494b..259bf4f9c964 100644
--- a/pkgs/servers/web-apps/weblate/default.nix
+++ b/pkgs/servers/web-apps/weblate/default.nix
@@ -51,16 +51,13 @@
       pyparsing = super.pyparsing.overridePythonAttrs (old: {
         nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ self.flit-core ];
       });
-      pillow = super.pillow.overridePythonAttrs (old: {
-        buildInputs = (old.buildInputs or [ ]) ++ [ xorg.libxcb ];
-      });
-      ua-parser = super.ua-parser.overridePythonAttrs (old: {
-        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ self.pyyaml ];
-        postPatch = ''
-          substituteInPlace setup.py \
-            --replace "pyyaml ~= 5.4.0" "pyyaml~=6.0"
-        '';
-      });
+      # ua-parser = super.ua-parser.overridePythonAttrs (old: {
+      #   nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ self.pyyaml ];
+      #   postPatch = ''
+      #     substituteInPlace setup.py \
+      #       --replace "pyyaml ~= 5.4.0" "pyyaml~=6.0"
+      #   '';
+      # });
       jarowinkler = super.jarowinkler.overridePythonAttrs (old: {
         nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ self.scikit-build ];
       });
