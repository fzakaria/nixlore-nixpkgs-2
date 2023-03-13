From: "Pavel Zolotarevskiy" <contact@flexagoon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] darktile: 0.0.10 -> 0.0.11
Date: Mon, 13 Mar 2023 16:12:28 +0000
Message-ID: <221013.patch.226d00a9955d@nixpkgs.nixlore.dev>
In-Reply-To: <221013@nixpkgs.nixlore.dev>
References: <221013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221013/commits/226d00a9955d3dbc9fa8ddad172bcb0c832c3117
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/terminal-emulators/darktile/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/darktile/default.nix b/pkgs/applications/terminal-emulators/darktile/default.nix
index 80d3d6187d1a..f17ee08317e2 100644
--- a/pkgs/applications/terminal-emulators/darktile/default.nix
+++ b/pkgs/applications/terminal-emulators/darktile/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "darktile";
-  version = "0.0.10";
+  version = "0.0.11";
 
   src = fetchFromGitHub {
     owner = "liamg";
     repo = "darktile";
     rev = "v${version}";
-    sha256 = "0pdj4yv3qrq56gb67p85ara3g8qrzw5ha787bl2ls4vcx85q7303";
+    sha256 = "0pr38482an4kkml2lj2xd3z4xnynx5jiix6r8wfaphlq1i4g4yrk";
   };
 
   nativeBuildInputs = [ go pkg-config ];
@@ -38,11 +38,6 @@ stdenv.mkDerivation rec {
     libGL
   ];
 
-  postPatch = ''
-    substituteInPlace scripts/build.sh \
-      --replace "bash" "sh"
-  '';
-
   postConfigure = ''
     export GOPATH=$TMP/go
   '';
