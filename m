From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tests: Add pkgs-lib
Date: Mon, 28 Mar 2022 07:14:47 +0000
Message-ID: <166044.patch.6febb906a84b@nixpkgs.nixlore.dev>
In-Reply-To: <166044@nixpkgs.nixlore.dev>
References: <166044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166044/commits/6febb906a84b3deb8311a7144a5598aff1b43691
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the following work

    ofborg build tests.pkgs-lib
---
 pkgs/test/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 4110327946d9..0e1b9c2ac7a0 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -69,4 +69,6 @@ with pkgs;
   dhall = callPackage ./dhall { };
 
   makeWrapper = callPackage ./make-wrapper {};
+
+  pkgs-lib = recurseIntoAttrs (import ../pkgs-lib/tests { inherit pkgs; });
 }
