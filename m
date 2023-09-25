From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmo: init at 0.18.4
Date: Mon, 25 Sep 2023 11:20:56 +0000
Message-ID: <257247.patch.fe25f0bf9120@nixpkgs.nixlore.dev>
In-Reply-To: <257247@nixpkgs.nixlore.dev>
References: <257247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257247/commits/fe25f0bf9120e6564fd99f64bb7aa0a0243b1e53
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Roman Volosatovs <rvolosatovs@riseup.net>
---
 pkgs/development/tools/cosmo/default.nix | 53 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/tools/cosmo/default.nix

diff --git a/pkgs/development/tools/cosmo/default.nix b/pkgs/development/tools/cosmo/default.nix
new file mode 100644
index 000000000000..308893542d59
--- /dev/null
+++ b/pkgs/development/tools/cosmo/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}: let
+  system = stdenvNoCC.hostPlatform.system;
+  version = "0.18.4";
+
+  hash =
+    {
+      aarch64-darwin = "sha256-Nk/mhtgdOISc9JbnZAEQ/g6ubie+SnRM729zpG6/lo4=";
+      aarch64-linux = "sha256-lPXbbF/Zr1+XRB04KxnVt7DxpJCN5xCinTxPDDg4h2Y=";
+      x86_64-darwin = "sha256-tCjhQXsfyePHHeTz3zoz+dp9MPGo7ST1bGQjaM1OBgk=";
+      x86_64-linux = "sha256-bwvOJAr0KoAI808OaGZB5uhG1J0dzrodr3ZXK5/9S7Q=";
+      x86_64-windows = "sha256-3W/QzY7jcVxGkHsEsfNyhvDzca2TC/sTxN5/AOFZz/g=";
+    }
+    .${system}
+    or (throw "Unsupported system: ${system}");
+in
+  stdenvNoCC.mkDerivation rec {
+    inherit
+      version
+      ;
+    pname = "cosmo";
+
+    preferLocalBuild = true;
+    dontUnpack = true;
+
+    src = fetchurl {
+      inherit
+        hash
+        ;
+      url = "https://cosmonic.sh/cosmo-${system}-${version}";
+    };
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+      cp $src $out/bin/cosmo
+      chmod +x $out/bin/cosmo
+
+      runHook postInstall
+    '';
+
+    meta = with lib; {
+      description = "Leverage the power and flexibility of WebAssembly. Take your ideas from concept to deployed anywhere, at scale, in minutes.";
+      homepage = "https://cosmonic.com/";
+      license = licenses.unfree;
+      maintainers = with maintainers; [rvolosatovs];
+      platforms = with platforms; linux ++ darwin ++ windows;
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8388ef624c6b..3615eee69748 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20890,6 +20890,8 @@ with pkgs;
 
   cog = callPackage ../development/web/cog { };
 
+  cosmo = callPackage ../development/tools/cosmo { };
+
   inherit (cosmopolitan) cosmocc;
 
   python-cosmopolitan = callPackage ../development/interpreters/python-cosmopolitan { };
