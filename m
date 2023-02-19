From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pipewire: don't introduce failures during NixOS 22.11 maintenance
Date: Sun, 19 Feb 2023 08:49:02 +0000
Message-ID: <217105.patch.7736b0e292e7@nixpkgs.nixlore.dev>
In-Reply-To: <217105@nixpkgs.nixlore.dev>
References: <217105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217105/commits/7736b0e292e71f496f3c11e7500d897d90b573d6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pipewire/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index f879348e4883..3eb84def8763 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -118,6 +118,11 @@ let
       })
     ];
 
+    # Don't introduce failures during NixOS 22.11 maintenance.
+    postPatch = ''
+      sed '1i#define PW_ENABLE_DEPRECATED' -i src/pipewire/keys.h
+    '';
+
     nativeBuildInputs = [
       docutils
       doxygen
