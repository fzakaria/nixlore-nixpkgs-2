From: "joshvanl" <me@joshvanl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dapr-cli: 1.8.1 -> 1.10.0
Date: Thu, 30 Mar 2023 17:21:34 +0000
Message-ID: <223934.patch.dd6de392b3f7@nixpkgs.nixlore.dev>
In-Reply-To: <223934@nixpkgs.nixlore.dev>
References: <223934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223934/commits/dd6de392b3f7194765259084f2b7a2e6ea8bdd06
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: joshvanl <me@joshvanl.dev>
---
 pkgs/development/tools/dapr/cli/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/dapr/cli/default.nix b/pkgs/development/tools/dapr/cli/default.nix
index 084b14b017f0..f670ff10e577 100644
--- a/pkgs/development/tools/dapr/cli/default.nix
+++ b/pkgs/development/tools/dapr/cli/default.nix
@@ -2,19 +2,21 @@
 
 buildGoModule rec {
   pname = "dapr-cli";
-  version = "1.8.1";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "dapr";
     repo = "cli";
     rev = "v${version}";
-    sha256 = "sha256-NzHg/pn0Gek3JhcdOBFilmmw0xaKtjTote11LLr4oj8=";
+    sha256 = "sha256-LBsJjAtsKlecRhes9q+HYCwlhZn0jUhhEzu62nATGz8=";
   };
 
-  vendorSha256 = "sha256-ZsuDaFcBPZuyt5rmjeBkzkrphCCcraLZCrMiQ2FtAUc=";
+  vendorSha256 = "sha256-8xRU/CJMP39U/sXug17ck5cHPz5ujFU/XKpGnEq93tg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
+  subPackages = [ "." ];
+
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
