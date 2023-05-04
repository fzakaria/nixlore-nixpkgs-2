From: "Simon Kohlmeyer" <simon.kohlmeyer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giada: unstable-2021-09-24 -> unstable-2023-05-02
Date: Thu, 04 May 2023 21:43:53 +0000
Message-ID: <229986.patch.58421a97abd4@nixpkgs.nixlore.dev>
In-Reply-To: <229986@nixpkgs.nixlore.dev>
References: <229986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229986/commits/58421a97abd4267bbc3680964ee2a1016cc95c85
X-GitHub-Login: voidus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/applications/audio/giada/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
index c5dcec05a9d1..054518369745 100644
--- a/pkgs/applications/audio/giada/default.nix
+++ b/pkgs/applications/audio/giada/default.nix
@@ -15,18 +15,21 @@
 , libogg
 , libvorbis
 , libopus
+, libXrandr
+, fmt_8
+, nlohmann_json
 }:
 
 stdenv.mkDerivation rec {
   pname = "giada";
-  version = "unstable-2021-09-24";
+  version = "unstable-2023-05-02";
 
   src = fetchFromGitHub {
     owner = "monocasual";
     repo = pname;
     # Using master with https://github.com/monocasual/giada/pull/509 till a new release is done.
-    rev = "f117a8b8eef08d904ef1ab22c45f0e1fad6b8a56";
-    sha256 = "01hb981lrsyk870zs8xph5fm0z7bbffpkxgw04hq487r804mkx9j";
+    rev = "9bffd0976daa3e73c9c7199d0051cb8518dbab7a";
+    sha256 = "sha256-LatkdqVGRCslaxrwZfZDmzYlqZx/8/3DwdnmLX0cdI4=";
     fetchSubmodules = true;
   };
 
@@ -46,6 +49,9 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    fmt_8
+    nlohmann_json
+    libXrandr
     rtmidi
     fltk
     libsndfile
