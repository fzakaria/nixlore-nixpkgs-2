From: "Matthew Piziak" <matthew.piziak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tdlib: 1.6.0 -> 1.6.9
Date: Wed, 28 Oct 2020 16:13:40 +0000
Message-ID: <101948.patch.5a6acc6a7fc8@nixpkgs.nixlore.dev>
In-Reply-To: <101948@nixpkgs.nixlore.dev>
References: <101948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101948/commits/5a6acc6a7fc89ef0f7d92751d3da71a195d5bc3f
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix hash

version 1.6.9 is not released, so use revision hash

add a comment to the rev about why we are not using `v${version}` anymore
---
 pkgs/development/libraries/tdlib/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
index 06909c078609..80defd4a5439 100644
--- a/pkgs/development/libraries/tdlib/default.nix
+++ b/pkgs/development/libraries/tdlib/default.nix
@@ -7,7 +7,13 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "tdlib";
     repo = "td";
+
+    # At version 1.6.0, this line was `rev = "v${version}". Version 1.6.9 uses an explicit revision hash because 1.6.9
+    # is not a tdlib GitHub release, and is therefore not hosted at `https://github.com/tdlib/td/releases/tag/v1.6.9`.
+    # Please return to the `rev = "v${version}"` style on the next version bump if you can, since that will allow
+    # `nixpkgs-update` to update the package automatically.
     rev = "32f2338bd199dd06a1b4b5f1ad14f2d4f2868f01";
+
     sha256 = "0wv03hlgzrsc04kcwnwz6dsmkdzvhb0i1wjs08gzivwxw06pkq4n";
   };
 
