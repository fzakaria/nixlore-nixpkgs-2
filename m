From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.LaTeXML: reenable tests except for epub
Date: Wed, 19 Aug 2020 16:53:28 +0000
Message-ID: <95812.patch.8b11b5083080@nixpkgs.nixlore.dev>
In-Reply-To: <95812@nixpkgs.nixlore.dev>
References: <95812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95812/commits/8b11b5083080644952cfd7fcb3d7f931a3ff599e
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Stig P <stig@stig.io>
---
 pkgs/top-level/perl-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 9d94de05e17c..d8858f976f60 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10711,7 +10711,9 @@ let
       sha256 = "92599b45fb587ac14b2ba9cc84b85d9ddc2deaf1cbdc2e89e7a6559e1fbb34cc";
     };
     propagatedBuildInputs = [ shortenPerlShebang ArchiveZip DBFile FileWhich IOString ImageSize JSONXS LWP ParseRecDescent PodParser TextUnidecode XMLLibXSLT ];
-    doCheck = false;  # epub test fails
+    preCheck = ''
+      rm t/931_epub.t # epub test fails
+    '';
     postPatch = ''
       patchSheBangs bin
     '';
