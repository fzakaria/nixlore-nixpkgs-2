From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zola: fix build with rust 1.45
Date: Sat, 10 Jul 2021 14:17:53 +0000
Message-ID: <129852.patch.5d8f7a4a2b47@nixpkgs.nixlore.dev>
In-Reply-To: <129852@nixpkgs.nixlore.dev>
References: <129852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129852/commits/5d8f7a4a2b47e1b46c18267890aa522ef2efdf72
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lexical_core 0.7.4 dependency doesn't build with rust 1.53.

The zola "next" branch updated it to 0.7.6 which builds fine so this
will be fixed in the next zola release. In the meantime, use the older
version of rust.
---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac525f720f28..42f5149719b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28320,6 +28320,9 @@ in
 
   zola = callPackage ../applications/misc/zola {
     inherit (darwin.apple_sdk.frameworks) CoreServices;
+    # Version 0.13.0 has the lexical_core 0.7.4 dependency that doesn't build
+    # with rust 1.53. This should be fixed in the next version.
+    rustPlatform = rustPackages_1_45.rustPlatform;
   };
 
   zombietrackergps = libsForQt5.callPackage ../applications/gis/zombietrackergps { };
