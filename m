From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] perl536Packages.Readonly: fix cross compilation
Date: Fri, 07 Apr 2023 02:07:15 +0000
Message-ID: <225086.patch.85ae63edfde4@nixpkgs.nixlore.dev>
In-Reply-To: <225086@nixpkgs.nixlore.dev>
References: <225086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225086/commits/85ae63edfde412fa0f7c543dcf43c515ec78b34b
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2e1955e97085..9b5ccf9cb5c9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20740,6 +20740,7 @@ let
       url = "mirror://cpan/authors/id/S/SA/SANKO/Readonly-2.05.tar.gz";
       hash = "sha256-SyNUJJGvAQ1EpcfIYSRHOKzHSrq65riDjTVN+xlGK14=";
     };
+    nativeBuildInputs = [ buildPackages.perl ];
     buildInputs = [ ModuleBuildTiny ];
     meta = {
       description = "Facility for creating read-only scalars, arrays, hashes";
