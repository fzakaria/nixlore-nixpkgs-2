From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "mautrix-telegram: add `prometheus-client` for metrics"
Date: Tue, 05 Oct 2021 18:08:54 +0000
Message-ID: <140657.patch.d570909db14f@nixpkgs.nixlore.dev>
In-Reply-To: <140657@nixpkgs.nixlore.dev>
References: <140657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140657/commits/d570909db14faa34439317502dc7fbcc56ab59eb
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e484541615d76826b2da3240bce5e842d58fbb41.

$ nix-instantiate -A mautrix-telegram
error: undefined variable 'prometheus-client' at /home/src/nixpkgs/pkgs/servers/mautrix-telegram/default.nix:63:5
---
 pkgs/servers/mautrix-telegram/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index b2dd5f4a97c4..bb2549f939f9 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -60,7 +60,6 @@ in with python.pkgs; buildPythonPackage rec {
     pillow
     lxml
     setuptools
-    prometheus-client
   ] ++ lib.optionals withE2BE [
     asyncpg
     python-olm
