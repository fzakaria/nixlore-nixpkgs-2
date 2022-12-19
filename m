From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pjsip: add patch for CVE-2022-31031
Date: Mon, 19 Dec 2022 10:40:32 +0000
Message-ID: <206836.patch.46218939699f@nixpkgs.nixlore.dev>
In-Reply-To: <206836@nixpkgs.nixlore.dev>
References: <206836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206836/commits/46218939699f5095e199dacbde957da335870ba7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54f22d3d27ef8105b196ae7c36d50a02c4609d0b)
---
 pkgs/applications/networking/pjsip/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
index f134474006ec..2eafd0c05f7b 100644
--- a/pkgs/applications/networking/pjsip/default.nix
+++ b/pkgs/applications/networking/pjsip/default.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation rec {
       url = "https://github.com/pjsip/pjproject/commit/c4d34984ec92b3d5252a7d5cddd85a1d3a8001ae.patch";
       sha256 = "sha256-hTUMh6bYAizn6GF+sRV1vjKVxSf9pnI+eQdPOqsdJI4=";
     })
+    (fetchpatch {
+      name = "CVE-2022-31031.patch";
+      url = "https://github.com/pjsip/pjproject/commit/450baca94f475345542c6953832650c390889202.patch";
+      sha256 = "sha256-30kHrmB51UIw4x/J6/CD+vPKf/gBYDCcFoUpwEWkDMY=";
+    })
   ];
 
   buildInputs = [ openssl libsamplerate ]
