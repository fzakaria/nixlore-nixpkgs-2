From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] perl536Packages.NetSSLeay: fix cross compilation
Date: Fri, 07 Apr 2023 02:07:11 +0000
Message-ID: <225086.patch.ca3f8ba90b74@nixpkgs.nixlore.dev>
In-Reply-To: <225086@nixpkgs.nixlore.dev>
References: <225086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225086/commits/ca3f8ba90b741baae5b078e2262f5c0622e42930
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2799a5dc37f1..f0b563c95fdf 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18240,7 +18240,7 @@ let
     preConfigure = ''
       mkdir openssl
       ln -s ${lib.getLib pkgs.openssl}/lib openssl
-      ln -s ${pkgs.openssl.bin}/bin openssl
+      ln -s ${buildPackages.openssl.bin}/bin openssl
       ln -s ${pkgs.openssl.dev}/include openssl
       export OPENSSL_PREFIX=$(realpath openssl)
     '';
