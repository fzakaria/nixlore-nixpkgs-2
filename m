From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] perlPackages.AlienLibxml2: enable strictDeps
Date: Sun, 26 Feb 2023 21:03:42 +0000
Message-ID: <218503.patch.e9f7a65db8e7@nixpkgs.nixlore.dev>
In-Reply-To: <218503@nixpkgs.nixlore.dev>
References: <218503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218503/commits/e9f7a65db8e7f2e14910122e68a8daaf3bd145eb
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when pkg-config is available AlienBuild uses it(PkgConfig::CommandLine) instead of -config
scripts

build logs compared and output diffed

perlPackages.XMLLibXML builds and buildlog compared
---
 pkgs/top-level/perl-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c75df40fce2c..ab1469d3c07c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -303,6 +303,8 @@ let
       url = "mirror://cpan/authors/id/P/PL/PLICEASE/Alien-Libxml2-0.17.tar.gz";
       hash = "sha256-c7RSRPC1w25TMsM1abgqGrLDPiY/HQB4XSADvK7GjbM=";
     };
+    strictDeps = true;
+    nativeBuildInputs = [ pkgs.pkg-config ];
     propagatedBuildInputs = [ AlienBuild ];
     buildInputs = [ pkgs.libxml2 MojoDOM58 SortVersions Test2Suite URI ];
     meta = {
