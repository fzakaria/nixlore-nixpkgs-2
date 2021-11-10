From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pidgin-with-plugins:: always create wrapper around pidgin
Date: Wed, 10 Nov 2021 08:03:52 +0000
Message-ID: <145321.patch.c21bbd5c796e@nixpkgs.nixlore.dev>
In-Reply-To: <145321@nixpkgs.nixlore.dev>
References: <145321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145321/commits/c21bbd5c796e30b46bd06873b9c45f5fd40846fe
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That way we make sure wrapper creation code does not bit rot.
---
 .../networking/instant-messengers/pidgin/default.nix        | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index bd6febeaf9d1..daef50506dde 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -92,8 +92,10 @@ let unwrapped = stdenv.mkDerivation rec {
   };
 };
 
-in if plugins == [] then unwrapped
-    else callPackage ./wrapper.nix {
+# Always wrap pidgin even if plugin list is empty.
+# That way we always evaluate 'wrapper.nix' and make
+# sure we can instantiate and build it on hydra.
+in callPackage ./wrapper.nix {
       inherit plugins;
       pidgin = unwrapped;
     }
