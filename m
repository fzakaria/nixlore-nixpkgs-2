From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Update pkgs/tools/networking/ndn-tools/default.nix
Date: Sun, 31 Oct 2021 17:19:39 +0000
Message-ID: <144012.patch.0869977774e7@nixpkgs.nixlore.dev>
In-Reply-To: <144012@nixpkgs.nixlore.dev>
References: <144012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144012/commits/0869977774e7eaab3f86a08044976c284abb2f2b
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/tools/networking/ndn-tools/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
index 6dacbd6b4bc3..72cf46a8b161 100644
--- a/pkgs/tools/networking/ndn-tools/default.nix
+++ b/pkgs/tools/networking/ndn-tools/default.nix
@@ -12,12 +12,9 @@
 , libpcap
 , fetchFromGitHub
 }:
-let
+stdenv.mkDerivation rec {
   pname = "ndn-tools";
   version = "0.7.1";
-in
-stdenv.mkDerivation {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "named-data";
