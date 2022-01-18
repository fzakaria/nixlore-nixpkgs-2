From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] discount: use deterministic mangling
Date: Tue, 18 Jan 2022 15:56:30 +0000
Message-ID: <155492.patch.d8ae5dc8134f@nixpkgs.nixlore.dev>
In-Reply-To: <155492@nixpkgs.nixlore.dev>
References: <155492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155492/commits/d8ae5dc8134f7f181d9ece8e68aa2ea1b55cbb44
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`discount` offers a randomized string mangling function which results in
non-deterministic output.

This commit disables the randomized mangling in favor of a deterministic
approach. `discount` has builtin support for this through the
`--debian-glitch` configuration flag.
---
 pkgs/tools/text/discount/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/text/discount/default.nix b/pkgs/tools/text/discount/default.nix
index 805876bd21e2..7f08629da3a6 100644
--- a/pkgs/tools/text/discount/default.nix
+++ b/pkgs/tools/text/discount/default.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
     "--pkg-config"
     "--shared"
     "--with-fenced-code"
+    # Use deterministic mangling
+    "--debian-glitch"
   ];
 
   enableParallelBuilding = true;
