From: "fedx-sudo" <fedx-sudo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitoxide: 0.10.0 -> 0.1.0
Date: Wed, 19 Jan 2022 19:39:11 +0000
Message-ID: <155710.patch.2dc28cff0bb6@nixpkgs.nixlore.dev>
In-Reply-To: <155710@nixpkgs.nixlore.dev>
References: <155710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155710/commits/2dc28cff0bb6cca251af5588586e84748b368b93
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitoxide: 0.10.0 -> 0.1.0

gitoxide: 0.10.0 -> 0.1.0
---
 .../version-management/gitoxide/default.nix           | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
index 570a4c06abf9..091caf7c559b 100644
--- a/pkgs/applications/version-management/gitoxide/default.nix
+++ b/pkgs/applications/version-management/gitoxide/default.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gitoxide";
-  version = "0.10.0";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "Byron";
     repo = "gitoxide";
     rev = "v${version}";
-    sha256 = "sha256-c29gmmkIOyS+HNq2kv53yq+sdEDmQbSmcvVGcd55/hk=";
+    sha256 = "sha256-04LtnEq+GVz87RRXasZrC0Vy0BjTEgW1p6beVP/4Ab8=";
   };
 
-  cargoSha256 = "sha256-oc7XpiOZj4bfqdwrEHj/CzNtWzYWFkgMJOySJNgxAGQ=";
+  cargoSha256 = "sha256-qko4Ov0HrNr4FRdVtz5B+GMOi/z1BKG03ao/DmMDz4U=";
 
   nativeBuildInputs = [ cmake pkg-config ];
   buildInputs = if stdenv.isDarwin
@@ -31,6 +31,11 @@ rustPlatform.buildRustPackage rec {
   # Needed to get openssl-sys to use pkg-config.
   OPENSSL_NO_VENDOR = 1;
 
+  postInstall =
+  ''
+  mv $out/bin/giop $out/bin/gix
+  mv $out/bin/gio $out/bin/ein
+  '';
   meta = with lib; {
     description = "A command-line application for interacting with git repositories";
     homepage = "https://github.com/Byron/gitoxide";
