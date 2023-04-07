From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] perl536Packages.ListMoreUtilsXS: fix cross compilation
Date: Fri, 07 Apr 2023 02:06:59 +0000
Message-ID: <225086.patch.3d771c6a8329@nixpkgs.nixlore.dev>
In-Reply-To: <225086@nixpkgs.nixlore.dev>
References: <225086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225086/commits/3d771c6a8329590ead5acfc0ebf448dc17fae1ff
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 36b0c812e8a1..c760ae0908ed 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -13456,8 +13456,9 @@ let
       hash = "sha256-6M5G1XwXnuzYdYKT6UAP8wCq8g/v4KnRW5/iMCucskI=";
     };
     preConfigure = ''
-      export LD=$CC
+      makeMakerFlags="CC=$CC LD=$CC";
     '';
+    nativeBuildInputs = [ buildPackages.perl ];
     meta = {
       description = "Provide the stuff missing in List::Util in XS";
       homepage = "https://metacpan.org/release/List-MoreUtils-XS";
