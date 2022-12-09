From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Revert "wayland: broken for darwin"
Date: Fri, 09 Dec 2022 16:35:56 +0000
Message-ID: <205327.patch.11dffd155d01@nixpkgs.nixlore.dev>
In-Reply-To: <205327@nixpkgs.nixlore.dev>
References: <205327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205327/commits/11dffd155d01d30e07d4dbfe6c6d6de05383be3a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c5ef87542626ce9836144b8eb50f1c24d69aa465.

Doesn't seem to be a problem any more.
---
 pkgs/development/libraries/wayland/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
index 87af23a97e0e..e3fc9c06c9d0 100644
--- a/pkgs/development/libraries/wayland/default.nix
+++ b/pkgs/development/libraries/wayland/default.nix
@@ -110,8 +110,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit; # Expat version
     platforms = if withLibraries then platforms.linux else platforms.unix;
     maintainers = with maintainers; [ primeos codyopel qyliss ];
-    # big sur doesn't support gcc stdenv and wayland doesn't build with clang
-    broken = stdenv.isDarwin;
   };
 
   passthru.version = version;
