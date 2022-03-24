From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Apply suggestions from code review
Date: Thu, 24 Mar 2022 18:22:15 +0000
Message-ID: <165667.patch.cb461a0ea526@nixpkgs.nixlore.dev>
In-Reply-To: <165667@nixpkgs.nixlore.dev>
References: <165667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165667/commits/cb461a0ea52699446f5852d8068c6d01cb395373
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/fnc/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/fnc/default.nix b/pkgs/applications/version-management/fnc/default.nix
index 1393ba51ab86..1e234dea5e3e 100644
--- a/pkgs/applications/version-management/fnc/default.nix
+++ b/pkgs/applications/version-management/fnc/default.nix
@@ -5,12 +5,11 @@ stdenv.mkDerivation rec {
   version = "0.10";
 
   src = fetchurl {
-    url = "https://fnc.bsdbox.org/tarball/${version}/${pname}-${version}.tar.gz";
+    url = "https://fnc.bsdbox.org/tarball/${version}/fnc-${version}.tar.gz";
     sha256 = "1phqxh0afky7q2qmhgjlsq1awbv4254yd8wpzxlww4p7a57cp0lk";
   };
 
-  buildInputs = [ zlib ncurses ] ++
-    (lib.optional stdenv.isDarwin libiconv);
+  buildInputs = [ libiconv ncurses zlib ];
 
   makeFlags = [ "PREFIX=$(out)" ];
 
