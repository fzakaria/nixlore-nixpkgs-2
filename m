From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] steamPackages.steam: use steam from PATH for desktop icon
Date: Wed, 02 Feb 2022 22:26:25 +0000
Message-ID: <157907.patch.fe77bc5ecca0@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907/commits/fe77bc5ecca00749fbd437fc09b3468df216e037
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/steam.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
index 4f92d1505cb1..9f4383919228 100644
--- a/pkgs/games/steam/steam.nix
+++ b/pkgs/games/steam/steam.nix
@@ -33,6 +33,10 @@ in stdenv.mkDerivation {
     cp ./subprojects/steam-devices/*.rules $out/etc/udev/rules.d/
     substituteInPlace $out/etc/udev/rules.d/60-steam-input.rules \
       --replace "/bin/sh" "${bash}/bin/bash"
+
+    # Use PATH to find steam, as /usr/bin/ path will always fail
+    substituteInPlace $out/share/applications/steam.desktop \
+      --replace "/usr/bin/steam" "steam"
   '';
 
   meta = with lib; {
