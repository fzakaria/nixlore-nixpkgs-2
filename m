From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] readstat: enable parallel building
Date: Thu, 19 Jan 2023 20:57:33 +0000
Message-ID: <211651.patch.fe29d4079f53@nixpkgs.nixlore.dev>
In-Reply-To: <211651@nixpkgs.nixlore.dev>
References: <211651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211651/commits/fe29d4079f53d89b3891f10d346b5584598d686d
X-GitHub-Login: alyssais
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
