From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: set enableParallelChecking = false
Date: Sun, 07 Nov 2021 14:55:31 +0000
Message-ID: <144986.patch.a79a2949017d@nixpkgs.nixlore.dev>
In-Reply-To: <144986@nixpkgs.nixlore.dev>
References: <144986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144986/commits/a79a2949017d6b2715995d743a89d50fc05ab55e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should hopefully make the tests more reliable
---
 pkgs/tools/networking/openssh/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index ad807c915979..9d5e89980fe3 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -103,6 +103,7 @@ stdenv.mkDerivation rec {
   hardeningEnable = [ "pie" ];
 
   doCheck = true;
+  enableParallelChecking = false;
   checkInputs = optional (!stdenv.isDarwin) hostname;
   preCheck = ''
     # construct a dummy HOME
