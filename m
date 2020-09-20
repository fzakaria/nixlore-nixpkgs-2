From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openblas: enable multiple outputs
Date: Sun, 20 Sep 2020 18:20:05 +0000
Message-ID: <98337.patch.598b04a952c1@nixpkgs.nixlore.dev>
In-Reply-To: <98337@nixpkgs.nixlore.dev>
References: <98337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98337/commits/598b04a952c1e9dbea680ce839a992195efbc081
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/openblas/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 89d88bdf564a..73a4ed09ade8 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -100,6 +100,9 @@ in
 stdenv.mkDerivation rec {
   pname = "openblas";
   version = "0.3.10";
+
+  outputs = [ "out" "dev" ];
+
   src = fetchFromGitHub {
     owner = "xianyi";
     repo = "OpenBLAS";
