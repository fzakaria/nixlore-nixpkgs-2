From: "David Terry" <me@xwvvvvwx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nodePackages.hsd: init at 2.2.0
Date: Fri, 25 Sep 2020 08:38:23 +0000
Message-ID: <98725.patch.52d7e318743e@nixpkgs.nixlore.dev>
In-Reply-To: <98725@nixpkgs.nixlore.dev>
References: <98725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98725/commits/52d7e318743e8e7190dcad14ffb26228b8d3155a
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default.nix        | 4 ++++
 pkgs/development/node-packages/node-packages.json | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index d7482e7c6b89..908b48968456 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -69,6 +69,10 @@ let
       meta.broken = since "10";
     };
 
+    hsd = super.hsd.override {
+      buildInputs = [ self.node-gyp-build pkgs.unbound ];
+    };
+
     insect = super.insect.override (drv: {
       nativeBuildInputs = drv.nativeBuildInputs or [] ++ [ pkgs.psc-package self.pulp ];
     });
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 0e46f65c7823..cc440747ac73 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -94,6 +94,7 @@
 , "html-minifier"
 , "htmlhint"
 , "http-server"
+, "hsd"
 , "hueadm"
 , "inliner"
 , "imapnotify"
