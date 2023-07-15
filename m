From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asterisk: apply patch for pjsip CVE-2023-27585
Date: Sat, 15 Jul 2023 13:54:05 +0000
Message-ID: <243648.patch.7b2995fc2c40@nixpkgs.nixlore.dev>
In-Reply-To: <243648@nixpkgs.nixlore.dev>
References: <243648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243648/commits/7b2995fc2c406346b2fe9ba668d6b4d88b67b538
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pjsip/pjproject/security/advisories/GHSA-q9cp-8wcq-7pfr
(cherry picked from commit 2a3d3107090ef1e54773925ff6f109c820b2a6f0)
---
 pkgs/servers/asterisk/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
index c49e5696a676..6d0b4c5805ea 100644
--- a/pkgs/servers/asterisk/default.nix
+++ b/pkgs/servers/asterisk/default.nix
@@ -48,6 +48,11 @@ let
       url = "https://github.com/pjsip/pjproject/commit/bc4812d31a67d5e2f973fbfaf950d6118226cf36.patch";
       sha256 = "sha256-bpc8e8VAQpfyl5PX96G++6fzkFpw3Or1PJKNPKl7N5k=";
     })
+    (fetchpatch {
+      name = "CVE-2023-27585.patch";
+      url = "https://github.com/pjsip/pjproject/commit/d1c5e4da5bae7f220bc30719888bb389c905c0c5.patch";
+      hash = "sha256-+yyKKTKG2FnfyLWnc4S80vYtDzmiu9yRmuqb5eIulPg=";
+    })
   ];
 
   common = { version, sha256, externals, pjsip_patches ? [ ] }: stdenv.mkDerivation {
