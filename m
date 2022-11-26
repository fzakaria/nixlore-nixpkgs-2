From: "Krisztian Szabo" <krisztian@deep-impact.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dot-http: remove at 0.2.0
Date: Sat, 26 Nov 2022 12:41:08 +0000
Message-ID: <203055.patch.fe91cc497de7@nixpkgs.nixlore.dev>
In-Reply-To: <203055@nixpkgs.nixlore.dev>
References: <203055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203055/commits/fe91cc497de796c8f21711d4ae3239e20ab76823
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broken package is abandoned and better alternatives exist:
https://github.com/Orange-OpenSource/hurl
---
 pkgs/development/tools/dot-http/default.nix | 28 ---------------------
 pkgs/top-level/aliases.nix                  |  3 ++-
 pkgs/top-level/all-packages.nix             |  5 ----
 3 files changed, 2 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/development/tools/dot-http/default.nix

diff --git a/pkgs/development/tools/dot-http/default.nix b/pkgs/development/tools/dot-http/default.nix
deleted file mode 100644
index d5a507d4ebba..000000000000
--- a/pkgs/development/tools/dot-http/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, pkg-config, openssl, libiconv, Security }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "dot-http";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "bayne";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "1s2q4kdldhb5gd14g2h6vzrbjgbbbs9zp2dgmna0rhk1h4qv0mml";
-  };
-
-  cargoSha256 = "013jyp2bgmssj1c18lm8jkb6q6jlhdrqzmyri6k5lgmfmb9dvkii";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [
-    libiconv Security
-  ];
-
-  meta = with lib; {
-    description = "Text-based scriptable HTTP client";
-    homepage = "https://github.com/bayne/dot-http";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ mredaelli ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2367481482e4..2ee296ee1908 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -374,10 +374,11 @@ mapAliases ({
   docker-edge = throw "'docker-edge' has been removed, it was an alias for 'docker'"; # Added 2022-06-05
   dolphinEmu = dolphin-emu; # Added 2021-11-10
   dolphinEmuMaster = dolphin-emu-beta; # Added 2021-11-10
+  dot-http = throw "'dot-http' has been removed: abandoned by upstream. Use hurl instead."; # Added 2023-01-16
   dotnet-netcore = dotnet-runtime; # Added 2021-10-07
   double_conversion = throw "'double_conversion' has been renamed to/replaced by 'double-conversion'"; # Converted to throw 2022-02-22
-  dragon-drop = throw "'dragon-drop' has been removed in favor of 'xdragon'"; # Added 2022-04-10;
   draftsight = throw "draftsight has been removed, no longer available as freeware"; # Added 2020-08-14
+  dragon-drop = throw "'dragon-drop' has been removed in favor of 'xdragon'"; # Added 2022-04-10;
   dust = throw "dust has been removed: abandoned by upstream"; # Added 2022-04-21
   dvb_apps = throw "dvb_apps has been removed"; # Added 2020-11-03
   dwarf_fortress = throw "'dwarf_fortress' has been renamed to/replaced by 'dwarf-fortress'"; # Converted to throw 2022-02-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed7f7bd924b5..ce3babc8bdd3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2572,11 +2572,6 @@ with pkgs;
 
   dpt-rp1-py = callPackage ../tools/misc/dpt-rp1-py { };
 
-  dot-http = callPackage ../development/tools/dot-http {
-    openssl = openssl_1_1;
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   doona = callPackage ../tools/security/doona { };
 
   dotter = callPackage ../tools/misc/dotter {
