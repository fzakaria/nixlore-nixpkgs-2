From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/science/computer-architecture/qtrvsim/default.nix
Date: Mon, 07 Mar 2022 10:15:38 +0000
Message-ID: <163128.patch.998540aa8db8@nixpkgs.nixlore.dev>
In-Reply-To: <163128@nixpkgs.nixlore.dev>
References: <163128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163128/commits/998540aa8db8ac5fefa2106971a52dbf4c111b05
X-GitHub-Login: jdupak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/computer-architecture/qtrvsim/default.nix        | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/science/computer-architecture/qtrvsim/default.nix b/pkgs/applications/science/computer-architecture/qtrvsim/default.nix
index 79e49448d1e1..24d9f642ec56 100644
--- a/pkgs/applications/science/computer-architecture/qtrvsim/default.nix
+++ b/pkgs/applications/science/computer-architecture/qtrvsim/default.nix
@@ -1,15 +1,20 @@
 { lib, stdenv, fetchFromGitHub, cmake, wrapQtAppsHook, qtbase }:
+
 stdenv.mkDerivation rec {
   pname = "QtRVSim";
   version = "0.9.1";
+
   src = fetchFromGitHub {
     owner = "cvut";
     repo = "qtrvsim";
     rev = "refs/tags/v${version}";
     sha256 = "AOksVS0drIBnK4RCxZw40yVxf4E8GjG9kU0rIZsY9gA=";
   };
+
   nativeBuildInputs = [ cmake wrapQtAppsHook ];
+
   buildInputs = [ qtbase ];
+
   meta = with lib; {
     description = "RISC-V CPU simulator for education purposes";
     longDescription = ''
