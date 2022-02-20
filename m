From: "Robert Scott" <github@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] meta.sourceProvenance: inline hasSourceProvenance
Date: Sun, 20 Feb 2022 19:30:49 +0000
Message-ID: <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
In-Reply-To: <161098@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098/commits/97bb4aaaa5f972c5cd241eb69c1975dad01477f1
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it may be what the license handling code does, but it's confusing and not very useful

Co-authored-by: Adam Joseph <54836058+a-m-joseph@users.noreply.github.com>
---
 pkgs/stdenv/generic/check-meta.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 96e2a40b2de9..4e5db210637a 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -89,13 +89,11 @@ let
     allowInsecurePredicate attrs ||
     builtins.getEnv "NIXPKGS_ALLOW_INSECURE" == "1";
 
-  hasSourceProvenance = attrs:
-    attrs ? meta.sourceProvenance;
 
   isNonSource = sourceTypes: lib.lists.any (t: !t.isSource) sourceTypes;
 
   hasNonSourceProvenance = attrs:
-    hasSourceProvenance attrs &&
+    (attrs ? meta.sourceProvenance) &&
     isNonSource (lib.lists.toList attrs.meta.sourceProvenance);
 
   # Allow granular checks to allow only some non-source-built packages
