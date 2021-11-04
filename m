From: "gsebil08" <gauthier.sebille@decathlon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rdkafka: 1.8.0 -> 1.8.2 Solves ssl.ca.location bug introduced in 1.8.0: https://github.com/edenhill/librdkafka/releases/tag/v1.8.2
Date: Thu, 04 Nov 2021 16:03:14 +0000
Message-ID: <144626.patch.f6956e17c50d@nixpkgs.nixlore.dev>
In-Reply-To: <144626@nixpkgs.nixlore.dev>
References: <144626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144626/commits/f6956e17c50dc739fbd02d7770a2b7d8209060e7
X-GitHub-Login: Gau-thier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rdkafka/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/rdkafka/default.nix b/pkgs/development/libraries/rdkafka/default.nix
index 78ffab44edd9..051dae8eab47 100644
--- a/pkgs/development/libraries/rdkafka/default.nix
+++ b/pkgs/development/libraries/rdkafka/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rdkafka";
-  version = "1.8.0";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "edenhill";
     repo = "librdkafka";
     rev = "v${version}";
-    sha256 = "sha256-LTO27UQqGHOEOXaw2Aln1i37ZaXIAKK8r7P2WAx8nIQ=";
+    sha256 = "sha256-YagvXeusHThUo5/1mMs+r+Nr03vAagdnFMkwX3hJsq4=";
   };
 
   nativeBuildInputs = [ pkg-config python3 ];
@@ -30,4 +30,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ commandodev ];
   };
-}
+}
\ No newline at end of file
