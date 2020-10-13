From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] open-policy-agent: only build opa
Date: Tue, 13 Oct 2020 22:05:15 +0000
Message-ID: <100451.patch.f528dd170f40@nixpkgs.nixlore.dev>
In-Reply-To: <100451@nixpkgs.nixlore.dev>
References: <100451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100451/commits/f528dd170f40f20669b36093a14832f07df34a15
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was building:

* generate-man
* genopacapabilities
* genopawasm
* opa
* wasm-rego-testgen
---
 pkgs/development/tools/open-policy-agent/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/open-policy-agent/default.nix b/pkgs/development/tools/open-policy-agent/default.nix
index d3fd81a0f941..50d80ef32f05 100644
--- a/pkgs/development/tools/open-policy-agent/default.nix
+++ b/pkgs/development/tools/open-policy-agent/default.nix
@@ -12,6 +12,8 @@ buildGoPackage rec {
     sha256 = "18hpanfrzg6xnq1g0yws6g0lw4y191pnrqphccv13j6kqk3k10ps";
   };
 
+  subPackages = [ "." ];
+
   buildFlagsArray = ''
     -ldflags=
       -X ${goPackagePath}/version.Version=${version}
