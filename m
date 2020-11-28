From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminal-typeracer: init at 2.0.2
Date: Sat, 28 Nov 2020 05:10:27 +0000
Message-ID: <93697.c735041136@nixpkgs.nixlore.dev>
In-Reply-To: <93697@nixpkgs.nixlore.dev>
References: <93697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93697#issuecomment-735041136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on darwin with the following patch:
```patch
diff --git a/pkgs/applications/misc/terminal-typeracer/default.nix b/pkgs/applications/misc/terminal-typeracer/default.nix
index 46ee0807c621..88f5cfefca7c 100644
--- a/pkgs/applications/misc/terminal-typeracer/default.nix
+++ b/pkgs/applications/misc/terminal-typeracer/default.nix
@@ -4,6 +4,8 @@
 , pkg-config
 , openssl
 , sqlite
+, libiconv
+, Security
 }:

 rustPlatform.buildRustPackage rec {
@@ -19,7 +21,7 @@ rustPlatform.buildRustPackage rec {

   cargoSha256 = "0ky8m23fjjbv7fr9776fjczpg0d43jxwnjxjpwz56jpynwnihfkl";

-  buildInputs = [ openssl sqlite ];
+  buildInputs = [ openssl sqlite ] ++ stdenv.lib.optionals stdenv.isDarwin [ libiconv Security ];
   nativeBuildInputs = [ pkg-config ];

   meta = with stdenv.lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d35887d91cf..38b0013e09b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24206,7 +24206,9 @@ in

   twinkle = qt5.callPackage ../applications/networking/instant-messengers/twinkle { };

-  terminal-typeracer = callPackage ../applications/misc/terminal-typeracer { };
+  terminal-typeracer = callPackage ../applications/misc/terminal-typeracer {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };

   ueberzug = with python3Packages; toPythonApplication ueberzug;
```
