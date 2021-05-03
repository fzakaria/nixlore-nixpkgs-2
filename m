From: "Zach" <zach@hipcreativeinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bump to newest mix2nix version and move elixir to nativeBuildInputs
Date: Mon, 03 May 2021 03:37:05 +0000
Message-ID: <121555.patch.3c47023ca643@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555/commits/3c47023ca643f0ae347bc278dea9dd09618f69f7
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mix2nix/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/mix2nix/default.nix b/pkgs/development/tools/mix2nix/default.nix
index b6f9bdace02d..44e4762c23a2 100644
--- a/pkgs/development/tools/mix2nix/default.nix
+++ b/pkgs/development/tools/mix2nix/default.nix
@@ -2,16 +2,17 @@
 
 stdenv.mkDerivation {
   pname = "mix2nix";
-  version = "0.1.2";
+  version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "ydlr";
     repo = "mix2nix";
-    rev = "b153a252f0689d3f6919e16c2df2fb3b6bcc9d2a";
-    sha256 = "15wyz7gdjywsqvsf1ad9gklvqsqi7lwgmyks3bjlc2sk6kpdxdmi";
+    rev = "66c277bdffb93da9a63e3f1ea42432a73e572b51";
+    sha256 = "11qn80im5zfbx25ibxqrgi90mglf8pnsmrqsami633mcf2gvj2hy";
   };
 
-  buildInputs = [ elixir erlang ];
+  nativeBuildInputs = [ elixir ];
+  buildInputs = [ erlang ];
 
   buildPhase = "mix escript.build";
   installPhase = "install -Dt $out/bin mix2nix";
