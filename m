From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxde: bring gtk2-x11 to the scope
Date: Sat, 07 May 2022 22:09:22 +0000
Message-ID: <172000.patch.d51fa879756e@nixpkgs.nixlore.dev>
In-Reply-To: <172000@nixpkgs.nixlore.dev>
References: <172000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172000/commits/d51fa879756e4f79ae20e77b10a70360c6f8e340
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxde/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/lxde/default.nix b/pkgs/desktops/lxde/default.nix
index 702b4bbb67d5..8421bc5dac62 100644
--- a/pkgs/desktops/lxde/default.nix
+++ b/pkgs/desktops/lxde/default.nix
@@ -2,6 +2,8 @@
 
 lib.makeScope pkgs.newScope (self: with self; {
 
+  inherit (pkgs) gtk2-x11;
+
   lxappearance = callPackage ./core/lxappearance { };
 
   lxappearance-gtk2 = callPackage ./core/lxappearance {
