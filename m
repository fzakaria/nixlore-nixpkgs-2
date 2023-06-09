From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] baserow: propagate `baserow_premium` otherwise package cannot start
Date: Fri, 09 Jun 2023 16:32:42 +0000
Message-ID: <236877.patch.bf07b81df8c2@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/bf07b81df8c20a3448eb520573c31d2d570f24fe
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/baserow/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/baserow/default.nix b/pkgs/servers/baserow/default.nix
index c9738a82b33e..3202da537244 100644
--- a/pkgs/servers/baserow/default.nix
+++ b/pkgs/servers/baserow/default.nix
@@ -63,6 +63,7 @@ with python.pkgs; buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = [
+    baserow_premium
     autobahn
     advocate
     antlr4-python3-runtime
