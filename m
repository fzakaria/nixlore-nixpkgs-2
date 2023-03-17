From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcompare: fix missing ldd
Date: Fri, 17 Mar 2023 16:36:51 +0000
Message-ID: <221691.patch.e282e145406a@nixpkgs.nixlore.dev>
In-Reply-To: <221691@nixpkgs.nixlore.dev>
References: <221691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221691/commits/e282e145406a961077b64926c1f6e8db8abe0832
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/bcompare/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
index 409652888caf..015fca96182b 100644
--- a/pkgs/applications/version-management/bcompare/default.nix
+++ b/pkgs/applications/version-management/bcompare/default.nix
@@ -41,7 +41,7 @@ let
 
       substituteInPlace $out/bin/${pname} \
         --replace "/usr/lib/beyondcompare" "$out/lib/beyondcompare" \
-        --replace "ldd" "${glibc.out}/bin/ldd" \
+        --replace "ldd" "${glibc.bin}/bin/ldd" \
         --replace "/bin/bash" "${runtimeShell}"
 
       # Create symlink bzip2 library
