From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yakuake: set outputs to reduce runtime closure
Date: Wed, 27 Apr 2022 14:52:19 +0000
Message-ID: <170637.patch.1b4deadbe6df@nixpkgs.nixlore.dev>
In-Reply-To: <170637@nixpkgs.nixlore.dev>
References: <170637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170637/commits/1b4deadbe6df7fa7f4ce708a5add3f6b54bac521
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/yakuake.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/kde/yakuake.nix b/pkgs/applications/kde/yakuake.nix
index 10bf27038ae9..7c98275b9173 100644
--- a/pkgs/applications/kde/yakuake.nix
+++ b/pkgs/applications/kde/yakuake.nix
@@ -23,6 +23,8 @@ mkDerivation {
     extra-cmake-modules kdoctools
   ];
 
+  outputs = [ "out" "dev" ];
+
   meta = {
     homepage = "https://yakuake.kde.org";
     description = "Quad-style terminal emulator for KDE";
