From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/78] flutter: Pass through the version attribute in the wrapper
Date: Sun, 13 Nov 2022 13:26:05 +0000
Message-ID: <201027.patch.b187edb802c2@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/b187edb802c25abd103aa71eb7f00663e25333d4
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/wrapper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index c2b1ee19cd52..fe7d95b61809 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -82,6 +82,7 @@ in
   nativeBuildInputs = [ makeWrapper ];
 
   passthru = flutter.passthru // {
+    inherit (flutter) version;
     unwrapped = flutter;
   };
 
