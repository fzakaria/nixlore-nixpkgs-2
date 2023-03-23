From: "Aroun" <zahrun@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm: fix fails to start while starting X server
Date: Thu, 23 Mar 2023 22:51:15 +0000
Message-ID: <222804.patch.912719c90fb1@nixpkgs.nixlore.dev>
In-Reply-To: <222804@nixpkgs.nixlore.dev>
References: <222804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222804/commits/912719c90fb1657b8b9d9c2ce0c5731a5d7f863a
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/sddm/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
index c75aba9d2615..7a8f16ef1b14 100644
--- a/pkgs/applications/display-managers/sddm/default.nix
+++ b/pkgs/applications/display-managers/sddm/default.nix
@@ -32,6 +32,12 @@ in mkDerivation {
       url = "https://github.com/sddm/sddm/commit/e93bf95c54ad8c2a1604f8d7be05339164b19308.patch";
       sha256 = "sha256:1rh6sdvzivjcl5b05fczarvxhgpjhi7019hvf2gadnwgwdg104r4";
     })
+    # Fix fails to start while starting X server
+    # See: https://github.com/sddm/sddm/pull/1324
+    (fetchpatch {
+      url = "https://github.com/sddm/sddm/commit/adfaa222fdfa6115ea2b320b0bbc2126db9270a5.patch";
+      sha256 = "sha256-q/YLlAjxluzHMKUUQglLo3RyyhERQGPHXGr56+4R9VU=";
+    })
   ];
 
   postPatch =
