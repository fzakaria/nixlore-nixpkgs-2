From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/43] readstat: enable parallel building
Date: Sat, 21 Jan 2023 16:24:58 +0000
Message-ID: <211960.patch.45a7ad746091@nixpkgs.nixlore.dev>
In-Reply-To: <211960@nixpkgs.nixlore.dev>
References: <211960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211960/commits/45a7ad746091ea246ddd94231c75a47f0436e490
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j4.
---
 pkgs/applications/science/math/readstat/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/math/readstat/default.nix b/pkgs/applications/science/math/readstat/default.nix
index cb9c16b28744..bb945b06ba13 100644
--- a/pkgs/applications/science/math/readstat/default.nix
+++ b/pkgs/applications/science/math/readstat/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libiconv ];
 
+  enableParallelBuilding = true;
+
   meta = {
     homepage = "https://github.com/WizardMac/ReadStat";
     description = "Command-line tool (+ C library) for converting SAS, Stata, and SPSS files";
