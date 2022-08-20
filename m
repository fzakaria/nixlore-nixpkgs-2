From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tidal-hifi: fix desktop file Exec=
Date: Sat, 20 Aug 2022 18:20:39 +0000
Message-ID: <187626.patch.b89be5671cbf@nixpkgs.nixlore.dev>
In-Reply-To: <187626@nixpkgs.nixlore.dev>
References: <187626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187626/commits/b89be5671cbf3b4110918bf71a0e6d2a7beebfdf
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tidal-hifi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/audio/tidal-hifi/default.nix b/pkgs/applications/audio/tidal-hifi/default.nix
index 1af5357cf0eb..929292f69dcd 100644
--- a/pkgs/applications/audio/tidal-hifi/default.nix
+++ b/pkgs/applications/audio/tidal-hifi/default.nix
@@ -106,6 +106,9 @@ stdenv.mkDerivation rec {
     makeWrapper $out/opt/tidal-hifi/tidal-hifi $out/bin/tidal-hifi \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
       "''${gappsWrapperArgs[@]}"
+
+    sed -i "$out/share/applications/tidal-hifi.desktop" \
+      -e "s@Exec=.*@Exec=$out/bin/tidal-hifi@"
   '';
 
   meta = with lib; {
