From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] breitbandmessung: throw later for unsupported systems
Date: Wed, 19 Jan 2022 14:06:40 +0000
Message-ID: <155643.patch.e533f9d3b2f2@nixpkgs.nixlore.dev>
In-Reply-To: <155643@nixpkgs.nixlore.dev>
References: <155643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155643/commits/e533f9d3b2f2c0d578c935741674d72a7a1ecee2
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will provide at least the `name` and `meta` attributes when
evaluating on such a system. `meta.platforms` and therefore
`meta.broken` can then be used to determine if the package can be
evaluated further.
---
 pkgs/applications/networking/breitbandmessung/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/breitbandmessung/default.nix b/pkgs/applications/networking/breitbandmessung/default.nix
index 2a57379d9916..31f33be38670 100644
--- a/pkgs/applications/networking/breitbandmessung/default.nix
+++ b/pkgs/applications/networking/breitbandmessung/default.nix
@@ -135,7 +135,7 @@ let
     };
 
     aarch64-darwin = x86_64-darwin;
-  }.${system} or (throw "Unsupported system: ${system}");
+  }.${system} or { src = throw "Unsupported system: ${system}"; };
 in
 stdenv.mkDerivation ({
   pname = "breitbandmessung";
