From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/27] perl536Packages.XMLLibXML: fix cross compilation
Date: Fri, 07 Apr 2023 02:07:08 +0000
Message-ID: <225086.patch.283a2e6a1f6b@nixpkgs.nixlore.dev>
In-Reply-To: <225086@nixpkgs.nixlore.dev>
References: <225086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225086/commits/283a2e6a1f6b123d2bc5f44477b7a2977b2511ab
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index da9d9a0f54e1..adfa57ff4076 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -27336,6 +27336,10 @@ let
     buildInputs = [ AlienBuild AlienLibxml2 ]
       ++ lib.optionals stdenv.isDarwin (with pkgs; [ libiconv zlib ]);
     propagatedBuildInputs = [ XMLSAX ];
+    nativeBuildInputs = [ buildPackages.perl ];
+    preConfigure = ''
+      makeMakerFlags="CC=$CC LD=$LD";
+    '';
     meta = {
       description = "Perl Binding for libxml2";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
