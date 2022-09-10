From: "Alain Zscheile" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zrythm: 1.0.0-beta.3.9.1 -> 1.0.0-beta.3.10.1
Date: Sat, 10 Sep 2022 23:36:28 +0000
Message-ID: <190730.patch.c880756e73d6@nixpkgs.nixlore.dev>
In-Reply-To: <190730@nixpkgs.nixlore.dev>
References: <190730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190730/commits/c880756e73d68cc333619cbe4b72bec604f15e23
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index 8b9139899bae..a6e9bdc18bee 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -67,13 +67,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zrythm";
-  version = "1.0.0-beta.3.9.1";
+  version = "1.0.0-beta.3.10.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-3UfvkED2KDTZr3LTic36uVA82rS+rO+vNDpn98tpwMI=";
+    hash = "sha256-gaIHMbvwXv7/MDhdAMHFJWhoCgnArpLwLWiGdTnN6Js=";
   };
 
   # this uses meson to build, but requires cmake for dependency detection
@@ -158,6 +158,7 @@ stdenv.mkDerivation rec {
     "-Dlsp_dsp=disabled"
     "-Db_lto=false"
     "-Ddebug=true"
+    "-Dfftw3_threads_separate_type=library"
   ];
 
   NIX_LDFLAGS = ''
