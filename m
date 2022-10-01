From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] plasma-nm: Build mobile parts too
Date: Sat, 01 Oct 2022 06:04:18 +0000
Message-ID: <193858.patch.d1fa81f702ea@nixpkgs.nixlore.dev>
In-Reply-To: <193858@nixpkgs.nixlore.dev>
References: <193858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193858/commits/d1fa81f702eace731ee282012d5e22186c6328ef
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the implementation, I don't think they'd be a problem on
stock Plasma.
---
 pkgs/desktops/plasma-5/plasma-nm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/plasma-5/plasma-nm/default.nix b/pkgs/desktops/plasma-5/plasma-nm/default.nix
index 54c8079cf5f4..9bbb3f153b72 100644
--- a/pkgs/desktops/plasma-5/plasma-nm/default.nix
+++ b/pkgs/desktops/plasma-5/plasma-nm/default.nix
@@ -23,6 +23,11 @@ mkDerivation {
     modemmanager-qt networkmanager-qt qca-qt5
     mobile-broadband-provider-info openconnect
   ];
+
+  cmakeFlags = [
+    "-DBUILD_MOBILE=ON"
+  ];
+
   patches = [
     (substituteAll {
       src = ./0002-openvpn-binary-path.patch;
