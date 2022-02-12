From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wireplumber: install system units to the right place
Date: Sat, 12 Feb 2022 13:15:38 +0000
Message-ID: <159546.patch.a55e18125780@nixpkgs.nixlore.dev>
In-Reply-To: <159546@nixpkgs.nixlore.dev>
References: <159546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159546/commits/a55e181257801cfd0d3f3aa1e18bdf208779e382
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pipewire/wireplumber.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
index b24803605883..cde73edf7904 100644
--- a/pkgs/development/libraries/pipewire/wireplumber.nix
+++ b/pkgs/development/libraries/pipewire/wireplumber.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation rec {
     "-Ddoc=${mesonEnableFeature enableDocs}"
     "-Dintrospection=${mesonEnableFeature enableGI}"
     "-Dsystemd-system-service=true"
+    "-Dsystemd-system-unit-dir=${placeholder "out"}/lib/systemd/system"
   ];
 
   passthru.updateScript = nix-update-script {
