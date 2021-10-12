From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] writeShellApplication: fix setting pipefail
Date: Tue, 12 Oct 2021 19:36:12 +0000
Message-ID: <141400.patch.97de845b60fb@nixpkgs.nixlore.dev>
In-Reply-To: <141400@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400/commits/97de845b60fbc5e6c074999c7158b2200810191f
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 707c5da0931f..692ac6801dee 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -280,7 +280,7 @@ rec {
         #!${runtimeShell}
         set -o errexit
         set -o nounset
-        set- o pipefail
+        set -o pipefail
 
         export PATH="${lib.makeBinPath runtimeInputs}:$PATH"
 
