From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsd: 0.18.0 -> 0.19.0
Date: Sun, 13 Dec 2020 20:24:32 +0000
Message-ID: <106850.patch.665fa6c53ab6@nixpkgs.nixlore.dev>
In-Reply-To: <106850@nixpkgs.nixlore.dev>
References: <106850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106850/commits/665fa6c53ab6ddc9e9080b28d9c278ab50506a02
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Peltoche/lsd/releases/tag/0.19.0
---
 pkgs/tools/misc/lsd/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/lsd/default.nix b/pkgs/tools/misc/lsd/default.nix
index 2acd5a789ab7..706b66d998c3 100644
--- a/pkgs/tools/misc/lsd/default.nix
+++ b/pkgs/tools/misc/lsd/default.nix
@@ -7,25 +7,24 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lsd";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "Peltoche";
     repo = pname;
     rev = version;
-    sha256 = "006fy87jrb77cpa6bywchcvq1p74vlpy151q1j4nsj8npbr02krj";
+    sha256 = "1iiczdsqw0i6cz492177z6lr8s7fikn151j8p76fmr77zk0bm6q2";
   };
 
-  cargoSha256 = "0mrvcca9y0vylcrbfxxba45v05qxd8z91vb4in88px60xah0dy3q";
+  cargoSha256 = "1r2mkpicsyihlrim3bnmscgg5rnaijpvgq8c846zqj7ly8v8qqvg";
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = ''
     installShellCompletion $releaseDir/build/lsd-*/out/{_lsd,lsd.{bash,fish}}
   '';
 
-  checkFlags = stdenv.lib.optionals stdenv.isDarwin [
-    "--skip meta::filetype::test::test_socket_type"
-  ];
+  # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
+  doCheck = false;
 
   passthru.tests = { inherit (nixosTests) lsd; };
 
