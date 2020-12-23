From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] add git dependency
Date: Wed, 23 Dec 2020 04:30:59 +0000
Message-ID: <107440.patch.28b8e3866606@nixpkgs.nixlore.dev>
In-Reply-To: <107440@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440/commits/28b8e38666067bcfb8b4f62ed7c4531fb8c00563
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/fetch-mix-deps.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
index 31f0821e81de..efdaba4368c8 100644
--- a/pkgs/development/beam-modules/fetch-mix-deps.nix
+++ b/pkgs/development/beam-modules/fetch-mix-deps.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, elixir, hex, rebar, rebar3, cacert }:
+{ stdenvNoCC, elixir, hex, rebar, rebar3, cacert, git }:
 
 { name, version, sha256, src, mixEnv ? "prod", debug ? false, meta ? { } }:
 
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation ({
 
   phases = [ "configurePhase" "downloadPhase" ];
 
-  nativeBuildInputs = [ elixir hex cacert ];
+  nativeBuildInputs = [ elixir hex cacert git ];
 
   inherit src;
 
