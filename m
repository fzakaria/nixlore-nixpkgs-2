From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] perl536Packages.ParseRecDescent: fix cross compilation
Date: Fri, 07 Apr 2023 02:07:14 +0000
Message-ID: <225086.patch.791ad3a1c67c@nixpkgs.nixlore.dev>
In-Reply-To: <225086@nixpkgs.nixlore.dev>
References: <225086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225086/commits/791ad3a1c67cf4ae47cab8b8e279f5456ff37083
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 48592519df4b..2e1955e97085 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19034,6 +19034,7 @@ let
       url = "mirror://cpan/authors/id/J/JT/JTBRAUN/Parse-RecDescent-1.967015.tar.gz";
       hash = "sha256-GUMzaky1TxeIpzPwgnwMVdtDENXq4V5UJjnJ3YVlbjc=";
     };
+    nativeBuildInputs = [ buildPackages.perl ];
     meta = {
       description = "Generate Recursive-Descent Parsers";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
