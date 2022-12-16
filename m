From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dumb-init: fix musl
Date: Fri, 16 Dec 2022 17:38:43 +0000
Message-ID: <206434.patch.9d302270e6d7@nixpkgs.nixlore.dev>
In-Reply-To: <206434@nixpkgs.nixlore.dev>
References: <206434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206434/commits/9d302270e6d78a69f8953aa25b808cc31d4150c1
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/dumb-init/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/dumb-init/default.nix b/pkgs/applications/virtualization/dumb-init/default.nix
index bb265dc5488a..fa408cb910bc 100644
--- a/pkgs/applications/virtualization/dumb-init/default.nix
+++ b/pkgs/applications/virtualization/dumb-init/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-aRh0xfmp+ToXIYjYaducTpZUHndZ5HlFZpFhzJ3yKgs=";
   };
 
-  buildInputs = [ glibc.static ];
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isMusl) [ glibc.static ];
 
   installPhase = ''
     runHook preInstall
