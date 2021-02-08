From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libfm: reset GTK2 to default
Date: Mon, 08 Feb 2021 05:27:57 +0000
Message-ID: <112366.patch.9e532fa74982@nixpkgs.nixlore.dev>
In-Reply-To: <112366@nixpkgs.nixlore.dev>
References: <112366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112366/commits/9e532fa7498254dd6a4a42b355deba7f1e250fb8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libfm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libfm/default.nix b/pkgs/development/libraries/libfm/default.nix
index 3e91c55743fe..255ddfa22ad7 100644
--- a/pkgs/development/libraries/libfm/default.nix
+++ b/pkgs/development/libraries/libfm/default.nix
@@ -8,8 +8,9 @@
 , pkg-config
 , vala
 , extraOnly ? false
-, withGtk3 ? true , gtk3, gtk2
+, withGtk3 ? false, gtk2, gtk3
 }:
+
 let
     gtk = if withGtk3 then gtk3 else gtk2;
     inherit (lib) optional;
