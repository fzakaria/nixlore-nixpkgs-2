From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wireplumber: also install system units
Date: Sat, 12 Feb 2022 13:15:37 +0000
Message-ID: <159546.patch.495a8d9bb3ad@nixpkgs.nixlore.dev>
In-Reply-To: <159546@nixpkgs.nixlore.dev>
References: <159546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159546/commits/495a8d9bb3ad0fd3a65ad3f3dd8eb3b529a4521c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pipewire/wireplumber.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
index 9ab197278d0a..b24803605883 100644
--- a/pkgs/development/libraries/pipewire/wireplumber.nix
+++ b/pkgs/development/libraries/pipewire/wireplumber.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
     "-Delogind=disabled"
     "-Ddoc=${mesonEnableFeature enableDocs}"
     "-Dintrospection=${mesonEnableFeature enableGI}"
+    "-Dsystemd-system-service=true"
   ];
 
   passthru.updateScript = nix-update-script {
