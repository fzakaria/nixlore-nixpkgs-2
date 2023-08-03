From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upower: fix cross compilation
Date: Thu, 03 Aug 2023 10:06:23 +0000
Message-ID: <246945.patch.93549fe19a91@nixpkgs.nixlore.dev>
In-Reply-To: <246945@nixpkgs.nixlore.dev>
References: <246945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246945/commits/93549fe19a91d6909e24ca3b659e5865ec3439cf
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in postFixup we process the installedTests, but these only get built when introspection is enabled.
introspection builds cleanly today, so we can just go back to using upstream defaults.
---
 pkgs/os-specific/linux/upower/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
index 8772c081e037..f149e9153583 100644
--- a/pkgs/os-specific/linux/upower/default.nix
+++ b/pkgs/os-specific/linux/upower/default.nix
@@ -110,7 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dsystemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
     "-Dudevrulesdir=${placeholder "out"}/lib/udev/rules.d"
     "-Dudevhwdbdir=${placeholder "out"}/lib/udev/hwdb.d"
-    "-Dintrospection=${if (stdenv.buildPlatform == stdenv.hostPlatform) then "auto" else "disabled"}"
     "-Dgtk-doc=${lib.boolToString withDocs}"
     "-Dinstalled_test_prefix=${placeholder "installedTests"}"
   ];
