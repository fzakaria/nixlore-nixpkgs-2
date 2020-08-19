From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.LaTeXML: use host perl
Date: Wed, 19 Aug 2020 16:53:27 +0000
Message-ID: <95812.patch.6220a3350911@nixpkgs.nixlore.dev>
In-Reply-To: <95812@nixpkgs.nixlore.dev>
References: <95812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95812/commits/6220a33509110bb7bb78e4e9e743e6dc829b1891
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use patchShebangs to replace #!.../bin/env perl with the host perl
---
 pkgs/top-level/perl-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f7878f1910e0..9d94de05e17c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10712,6 +10712,9 @@ let
     };
     propagatedBuildInputs = [ shortenPerlShebang ArchiveZip DBFile FileWhich IOString ImageSize JSONXS LWP ParseRecDescent PodParser TextUnidecode XMLLibXSLT ];
     doCheck = false;  # epub test fails
+    postPatch = ''
+      patchSheBangs bin
+    '';
     postInstall = ''
       shortenPerlShebang $out/bin/latexml
       shortenPerlShebang $out/bin/latexmlc
