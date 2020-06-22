From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tokei: 11.2.1 -> 12.0.3
Date: Mon, 22 Jun 2020 17:51:44 +0000
Message-ID: <91298.patch.35223c6cdf83@nixpkgs.nixlore.dev>
In-Reply-To: <91298@nixpkgs.nixlore.dev>
References: <91298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91298/commits/35223c6cdf83af86f471056d78384cb6b2e6c6c3
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/XAMPPRocky/tokei/releases/tag/v12.0.0

https://github.com/XAMPPRocky/tokei/compare/v12.0.0...v12.0.3

---

Breaking Changes

    The JSON Output and format of `Languages` has changed.

    The JSON feature has been removed and is now included by default.

    `Stats` has been split into `Report` and `CodeStats` to better
    represent the separation between analysing a file versus a blob of
    code.
---
 pkgs/development/tools/misc/tokei/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/tokei/default.nix b/pkgs/development/tools/misc/tokei/default.nix
index dee4c910fb80..a7df25445dc6 100644
--- a/pkgs/development/tools/misc/tokei/default.nix
+++ b/pkgs/development/tools/misc/tokei/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tokei";
-  version = "11.2.1";
+  version = "12.0.3";
 
   src = fetchFromGitHub {
     owner = "XAMPPRocky";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1bdq66si9vvvyf5nia8ww77imp0f8jas0yfcvq1rialwm9922dfl";
+    sha256 = "1imfjgjrsqxwrz7n574xpsh6xp44sb3dkccgg7xpn5playilmbgp";
   };
 
-  cargoSha256 = "17666wh4sfzhgxngymd02892mqpkr8jm6a4w95wwsc9iinzbygrm";
+  cargoSha256 = "0350q3jb0b3jmpcfx9jhjfpfb64v2f3h5z59n9ixr0lml0y0idkq";
 
   buildInputs = stdenv.lib.optionals stdenv.isDarwin [
     libiconv darwin.apple_sdk.frameworks.Security
