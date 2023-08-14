From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnu-config: set dontUpdateAutotoolsGnuConfigScripts = true
Date: Mon, 14 Aug 2023 09:51:28 +0000
Message-ID: <249088.patch.3ddf69b37d47@nixpkgs.nixlore.dev>
In-Reply-To: <249088@nixpkgs.nixlore.dev>
References: <249088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249088/commits/3ddf69b37d472e6cb548deb9ab0a3004543b4070
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gnu-config/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/gnu-config/default.nix b/pkgs/development/libraries/gnu-config/default.nix
index 4b115d47f98a..2b088eb459ad 100644
--- a/pkgs/development/libraries/gnu-config/default.nix
+++ b/pkgs/development/libraries/gnu-config/default.nix
@@ -31,6 +31,13 @@ in stdenv.mkDerivation {
     runHook postUnpack
   '';
 
+  # If this isn't set, `pkgs.gnu-config.overrideAttrs( _: { patches
+  # = ...; })` will behave very counterintuitively: the (unpatched)
+  # gnu-config from the updateAutotoolsGnuConfigScriptsHook stdenv's
+  # defaultNativeBuildInputs will "update" the patched gnu-config by
+  # reverting the patch!
+  dontUpdateAutotoolsGnuConfigScripts = true;
+
   dontConfigure = true;
   dontBuild = true;
 
