From: "Valentin Brandl" <valentin.brandl@ebsnet.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update to current version
Date: Mon, 07 Nov 2022 12:34:27 +0000
Message-ID: <200019.patch.87cca7b0edfb@nixpkgs.nixlore.dev>
In-Reply-To: <200019@nixpkgs.nixlore.dev>
References: <200019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200019/commits/87cca7b0edfbc5800b5561d7542fd9ca469b55df
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-deb/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-deb/default.nix b/pkgs/development/tools/rust/cargo-deb/default.nix
index 2eb2ddd2d984..9bf4e9e53d73 100644
--- a/pkgs/development/tools/rust/cargo-deb/default.nix
+++ b/pkgs/development/tools/rust/cargo-deb/default.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-deb";
-  version = "1.30.0";
+  version = "1.41.0";
 
   src = fetchFromGitHub {
-    owner = "mmstick";
+    owner = "kornelski";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-rAmG6Aj0D9dHVueh1BN1Chhit+XFhqGib1WTvMDy0LI=";
+    sha256 = "sha256-2N7KFkR0HZHvEO6ud88MyvPi4epyq0ISMXz+RPWNDoQ=";
   };
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security ];
 
-  cargoSha256 = "sha256-MEpyEdjLWNZvqE7gJLvQ169tgmJRzec4vqQI9fF3xr8=";
+  cargoSha256 = "sha256-PJLKEcbWlGqfi7RxWO4mwxByMD/qeK0MWy+r61WSKzo=";
 
   preCheck = ''
     substituteInPlace tests/command.rs \
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Generate Debian packages from information in Cargo.toml";
-    homepage = "https://github.com/mmstick/cargo-deb";
+    homepage = "https://github.com/kornelski/cargo-deb";
     license = licenses.mit;
     # test failures:
     #   control::tests::generate_scripts_generates_maintainer_scripts_for_unit
