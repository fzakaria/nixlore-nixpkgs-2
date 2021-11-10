From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "pidgin-with-plugins:: always create wrapper around pidgin"
Date: Wed, 10 Nov 2021 08:03:53 +0000
Message-ID: <145321.patch.d0b603da5153@nixpkgs.nixlore.dev>
In-Reply-To: <145321@nixpkgs.nixlore.dev>
References: <145321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145321/commits/d0b603da51533d8a1012226a29682cfce89d092e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c21bbd5c796e30b46bd06873b9c45f5fd40846fe.

pidgin is pidgin-with-plugins. The commit breaks chatty and others
who try to access `'pidgin` attributes.
---
 .../networking/instant-messengers/pidgin/default.nix        | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index daef50506dde..bd6febeaf9d1 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -92,10 +92,8 @@ let unwrapped = stdenv.mkDerivation rec {
   };
 };
 
-# Always wrap pidgin even if plugin list is empty.
-# That way we always evaluate 'wrapper.nix' and make
-# sure we can instantiate and build it on hydra.
-in callPackage ./wrapper.nix {
+in if plugins == [] then unwrapped
+    else callPackage ./wrapper.nix {
       inherit plugins;
       pidgin = unwrapped;
     }
