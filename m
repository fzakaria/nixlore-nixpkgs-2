From: "Ivan Nikolaenko" <ivan.nikolaenko@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rauc: fix cross-compilation
Date: Wed, 31 May 2023 11:36:31 +0000
Message-ID: <235185.patch.1b7ba8a45b8b@nixpkgs.nixlore.dev>
In-Reply-To: <235185@nixpkgs.nixlore.dev>
References: <235185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235185/commits/1b7ba8a45b8b690d6847b74205a2e0880f431390
X-GitHub-Login: unbel13ver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add glib to nativeBuildInputs for gdbus-codegen

Signed-off-by: Ivan Nikolaenko <ivan.nikolaenko@unikie.com>
---
 pkgs/tools/misc/rauc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/rauc/default.nix b/pkgs/tools/misc/rauc/default.nix
index 3548ba6975ff..c6bb154ab229 100644
--- a/pkgs/tools/misc/rauc/default.nix
+++ b/pkgs/tools/misc/rauc/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [ pkg-config meson ninja ];
+  nativeBuildInputs = [ pkg-config meson ninja glib ];
 
   buildInputs = [ curl dbus glib json-glib openssl util-linux libnl systemd ];
 
