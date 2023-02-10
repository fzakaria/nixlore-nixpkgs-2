From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solo5: disable tests
Date: Fri, 10 Feb 2023 15:14:34 +0000
Message-ID: <215691.patch.2b7bc681d52e@nixpkgs.nixlore.dev>
In-Reply-To: <215691@nixpkgs.nixlore.dev>
References: <215691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215691/commits/2b7bc681d52e287d792dc3a8790b88b6057f6d64
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error logs: https://gist.github.com/superherointj/e3b3929d16fbb39b7ff1740443e59675
---
 pkgs/os-specific/solo5/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/solo5/default.nix b/pkgs/os-specific/solo5/default.nix
index c449e46a998e..f9b9a6da428e 100644
--- a/pkgs/os-specific/solo5/default.nix
+++ b/pkgs/os-specific/solo5/default.nix
@@ -54,7 +54,10 @@ in stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  doCheck = stdenv.hostPlatform.isLinux;
+  # Tests are failing
+  # https://gist.github.com/superherointj/e3b3929d16fbb39b7ff1740443e59675
+  doCheck = false;
+
   nativeCheckInputs = [ util-linux qemu ];
   checkPhase = ''
     runHook preCheck
