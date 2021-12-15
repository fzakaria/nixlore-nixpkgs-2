From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: skip performance sensitive tests
Date: Wed, 15 Dec 2021 19:21:33 +0000
Message-ID: <150882.patch.3c8cb0d6d19a@nixpkgs.nixlore.dev>
In-Reply-To: <150882@nixpkgs.nixlore.dev>
References: <150882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150882/commits/3c8cb0d6d19a593c8c94a13aee3fdc56d73a3464
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e0d9f1bb03e4e84f8f00368bc318788fa687e72e)
---
 pkgs/development/interpreters/php/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 7a1ee2a2ebaf..bf2ff11158ec 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -212,6 +212,7 @@ let
           ;
 
           CXXFLAGS = lib.optionalString stdenv.cc.isClang "-std=c++11";
+          SKIP_PERF_SENSITIVE = 1;
 
           configureFlags =
             # Disable all extensions
