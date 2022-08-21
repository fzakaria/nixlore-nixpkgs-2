From: "Varun Narravula" <varun@cvte.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tidal-hifi: fix hardcoded path in .desktop file
Date: Sun, 21 Aug 2022 05:44:14 +0000
Message-ID: <187690.patch.0308a08fdca3@nixpkgs.nixlore.dev>
In-Reply-To: <187690@nixpkgs.nixlore.dev>
References: <187690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187690/commits/0308a08fdca3bec0ecbba95555af41a9de9dc1eb
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Exec= section in the .desktop file contained a hardcoded path
to /opt that prevented launching the application graphically; this
substitutes the hardcoded path with a proper path to the binary .
---
 pkgs/applications/audio/tidal-hifi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/audio/tidal-hifi/default.nix b/pkgs/applications/audio/tidal-hifi/default.nix
index 1af5357cf0eb..09aef8f0b9fe 100644
--- a/pkgs/applications/audio/tidal-hifi/default.nix
+++ b/pkgs/applications/audio/tidal-hifi/default.nix
@@ -103,6 +103,9 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
+    substituteInPlace $out/share/applications/tidal-hifi.desktop \
+          --replace "Exec=/opt/tidal-hifi/tidal-hifi" "Exec=$out/bin/tidal-hifi" \
+
     makeWrapper $out/opt/tidal-hifi/tidal-hifi $out/bin/tidal-hifi \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
       "''${gappsWrapperArgs[@]}"
