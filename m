From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dateutils: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:51:48 +0000
Message-ID: <602063.patch.765494a033c8@nixpkgs.nixlore.dev>
In-Reply-To: <602063@nixpkgs.nixlore.dev>
References: <602063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602063/commits/765494a033c801a7753eb3e9954c28d63f677b23
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dateutils/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/da/dateutils/package.nix b/pkgs/by-name/da/dateutils/package.nix
index a73c984fe2e1..2f1ce71491cb 100644
--- a/pkgs/by-name/da/dateutils/package.nix
+++ b/pkgs/by-name/da/dateutils/package.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/hroptatyr/dateutils/issues/148
   postPatch = "rm test/dzone.008.ctst";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     flex
@@ -36,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ tzdata ]; # needed for datezone
 
+  # Zoneinfo directory compiled into the tools
+  configureFlags = [ "TZDIR=${tzdata}/share/zoneinfo" ];
+
   enableParallelBuilding = true;
 
   doCheck = true;
