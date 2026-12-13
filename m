From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/83] linode-cli: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:53 +0000
Message-ID: <601939.patch.593a7ca9cede@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/593a7ca9cede707ab00d6d1d866122c8f28c3ce1
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I735d86c3b03854561c4a594f97b983d46a6a6964
---
 pkgs/by-name/li/linode-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/linode-cli/package.nix b/pkgs/by-name/li/linode-cli/package.nix
index dfcc29871575..7336ad9e2f94 100644
--- a/pkgs/by-name/li/linode-cli/package.nix
+++ b/pkgs/by-name/li/linode-cli/package.nix
@@ -60,7 +60,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.packaging
   ];
 
-  doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/linode-cli --skip-config --version | grep ${finalAttrs.version} > /dev/null
   '';
