From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elisa: add separate .dev output
Date: Thu, 07 Apr 2022 15:31:36 +0000
Message-ID: <167728.patch.198dcbbe349b@nixpkgs.nixlore.dev>
In-Reply-To: <167728@nixpkgs.nixlore.dev>
References: <167728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167728/commits/198dcbbe349bfa1ed4f9cf9e87691a4dc72d032a
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a separate .dev output prevents us from pulling all the .dev dependencies
into the runtime closure.
---
 pkgs/applications/kde/elisa.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/kde/elisa.nix b/pkgs/applications/kde/elisa.nix
index cdcca2cc9bb2..63639800d5f6 100644
--- a/pkgs/applications/kde/elisa.nix
+++ b/pkgs/applications/kde/elisa.nix
@@ -21,6 +21,8 @@
 mkDerivation rec {
   pname = "elisa";
 
+  outputs = [ "out" "dev" ];
+
   buildInputs = [ libvlc ];
 
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
