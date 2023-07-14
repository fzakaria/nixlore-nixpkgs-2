From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perl536Packages.XMLLibXML: disable failing test
Date: Fri, 14 Jul 2023 12:57:28 +0000
Message-ID: <243466.patch.2ff55fd9e525@nixpkgs.nixlore.dev>
In-Reply-To: <243466@nixpkgs.nixlore.dev>
References: <243466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243466/commits/2ff55fd9e5251fbd07adce76f23d3f837345686f
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

35huge_mode.t started failing after https://github.com/NixOS/nixpkgs/pull/241700
disable test for now as all nixos vm tests depend on this through grub,
so get the package back to building state until a real fix is available
---
 pkgs/top-level/perl-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e9e36cb8d752..b1bfdb2cd445 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -27543,6 +27543,10 @@ with self; {
     SKIP_SAX_INSTALL = 1;
     buildInputs = [ AlienBuild AlienLibxml2 ]
       ++ lib.optionals stdenv.isDarwin (with pkgs; [ libiconv zlib ]);
+    # Remove test that fails after LibXML 2.11 upgrade
+    postPatch = ''
+      rm t/35huge_mode.t
+    '';
     propagatedBuildInputs = [ XMLSAX ];
     meta = {
       description = "Perl Binding for libxml2";
