From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] netbsd.sys: set platforms
Date: Sun, 18 Apr 2021 12:09:14 +0000
Message-ID: <119793.patch.bdb8ec0ce622@nixpkgs.nixlore.dev>
In-Reply-To: <119793@nixpkgs.nixlore.dev>
References: <119793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119793/commits/bdb8ec0ce6223a4cb81ba0a396d4aa777683ab07
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's any reason for this not to be set.  Maybe it was
from before netbsd.headers overrode meta.platforms for its
constituents.
---
 pkgs/os-specific/bsd/netbsd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index fae11237964b..e3259cee7141 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -418,7 +418,7 @@ let
     sha256 = "123ilg8fqmp69bw6bs6nh98fpi1v2n9lamrzar61p27ji6sj7g0w";
     propagatedBuildInputs = [ include ];
     nativeBuildInputs = [ makeMinimal install tsort lorder statHook uudecode ];
-    #meta.platforms = lib.platforms.netbsd;
+    meta.platforms = lib.platforms.netbsd;
     extraPaths = [ common.src ];
     MKKMOD = "no";
     makeFlags = [ "FIRMWAREDIR=$(out)/libdata/firmware" ];
