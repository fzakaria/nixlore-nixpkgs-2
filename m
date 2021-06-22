From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/38] setup.sh: fatal: Invalid integer constant 'relHostOffset'
Date: Tue, 22 Jun 2021 01:33:00 +0000
Message-ID: <127736.patch.9ed0e1eebc7b@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/9ed0e1eebc7b2d0530e26b278195f50c67960a6a
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dereference variables passed to mapOffset
---
 pkgs/stdenv/generic/setup.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 12e5e091aac4..4a7232190f8b 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -399,7 +399,7 @@ findInputs() {
 
         # Host offset relative to the package currently being
         # built---as absolute an offset as will be used.
-        mapOffset relHostOffset
+        mapOffset "$relHostOffset"
         local hostOffsetNext="$mapOffsetResult"
 
         # Ensure we're in bounds relative to the package currently
@@ -418,7 +418,7 @@ findInputs() {
 
             # Target offset relative to the package currently being
             # built.
-            mapOffset relTargetOffset
+            mapOffset "$relTargetOffset"
             local targetOffsetNext="$mapOffsetResult"
 
             # Once again, ensure we're in bounds relative to the
