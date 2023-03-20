From: "Christopher Bergqvist" <chris@digitalpoetry.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cogl: Add missing patch decompression
Date: Mon, 20 Mar 2023 15:55:57 +0000
Message-ID: <222218.patch.6c96cf3d29f3@nixpkgs.nixlore.dev>
In-Reply-To: <222218@nixpkgs.nixlore.dev>
References: <222218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222218/commits/6c96cf3d29f3b169b768a27ed2de14d7b86852c8
X-GitHub-Login: cbergqvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the Bugzilla server started delivering compressed attachments at some point.
---
 pkgs/development/libraries/cogl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
index 74f09ce29283..a0c679b4fe01 100644
--- a/pkgs/development/libraries/cogl/default.nix
+++ b/pkgs/development/libraries/cogl/default.nix
@@ -41,11 +41,13 @@ stdenv.mkDerivation rec {
     (fetchpatch {
       url = "https://bug787443.bugzilla-attachments.gnome.org/attachment.cgi?id=359589";
       sha256 = "0f0d9iddg8zwy853phh7swikg4yzhxxv71fcag36f8gis0j5p998";
+      decode = "xz -d";
     })
 
     (fetchpatch {
       url = "https://bug787443.bugzilla-attachments.gnome.org/attachment.cgi?id=361056";
       sha256 = "09fyrdci4727fg6qm5aaapsbv71sf4wgfaqz8jqlyy61dibgg490";
+      decode = "xz -d";
     })
   ];
 
