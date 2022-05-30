From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] gsmlib: mark broken on x86_64
Date: Mon, 30 May 2022 20:41:53 +0000
Message-ID: <175520.patch.f19f5ec3887f@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/f19f5ec3887fe6727eb7d8f0b54475a2a09efe0d
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gsmlib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/gsmlib/default.nix b/pkgs/development/libraries/gsmlib/default.nix
index ec6646d98f57..a7a458d5d697 100644
--- a/pkgs/development/libraries/gsmlib/default.nix
+++ b/pkgs/development/libraries/gsmlib/default.nix
@@ -10,6 +10,7 @@ stdenv.mkDerivation rec {
   };
   nativeBuildInputs = [ autoreconfHook ];
   meta = with lib; {
+    broken = stdenv.isx86_64;
     description = "Library to access GSM mobile phones through GSM modems";
     homepage = "https://github.com/x-logLT/gsmlib";
     license = licenses.lgpl2;
