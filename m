From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vte-with-sixel: init
Date: Fri, 31 Mar 2023 17:53:57 +0000
Message-ID: <224104.patch.131f35518b7e@nixpkgs.nixlore.dev>
In-Reply-To: <224104@nixpkgs.nixlore.dev>
References: <224104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224104/commits/131f35518b7ed7f7241fb4e4551c6235f4b5bcaa
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fd2742e8d96..5aca6a9296c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24001,6 +24001,17 @@ with pkgs;
   vsqlite = callPackage ../development/libraries/vsqlite { };
 
   vte = callPackage ../development/libraries/vte { };
+  vte-with-sixel = vte.overrideAttrs (finalPkg: prevPkg: {
+    src = fetchFromGitLab {
+      domain = "gitlab.gnome.org";
+      owner = "gnome";
+      repo = "vte";
+      rev = "9b41cd1014299d01111b64b705f013e28398821a";
+      hash = "sha256-7gWGuaSxzXmwvjKqclV3kRdf2dNSBDyO9+ArqZwqUl4=";
+    };
+    mesonFlags = prevPkg.mesonFlags ++ [ "-Dsixel=true" ];
+  });
+
 
   vte-gtk4 = vte.override {
     gtkVersion = "4";
