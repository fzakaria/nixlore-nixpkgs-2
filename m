From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/wayland/ydotool/default.nix
Date: Mon, 28 Mar 2022 09:10:37 +0000
Message-ID: <166050.patch.4a82636526c0@nixpkgs.nixlore.dev>
In-Reply-To: <166050@nixpkgs.nixlore.dev>
References: <166050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166050/commits/4a82636526c0b61416675480453d7c6754ff467c
X-GitHub-Login: maxice8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/ydotool/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/wayland/ydotool/default.nix b/pkgs/tools/wayland/ydotool/default.nix
index 4227c3404136..79ffe47ad0c7 100644
--- a/pkgs/tools/wayland/ydotool/default.nix
+++ b/pkgs/tools/wayland/ydotool/default.nix
@@ -13,8 +13,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake scdoc ];
 
-  # fix call of /usr/bin/kill in the systemd service
-  # this is used for reloading the service
   postInstall = ''
     substituteInPlace ${placeholder "out"}/lib/systemd/user/ydotool.service \
       --replace /usr/bin/kill "${util-linux}/bin/kill"
