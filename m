From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.cargoBuildHook: do not use when buildPhase is set
Date: Sun, 28 Feb 2021 15:09:36 +0000
Message-ID: <114669.patch.fa0af36c2766@nixpkgs.nixlore.dev>
In-Reply-To: <114669@nixpkgs.nixlore.dev>
References: <114669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114669/commits/fa0af36c2766340dc8f8e55592b201a2652495b5
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #114659.
---
 pkgs/build-support/rust/hooks/cargo-build-hook.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
index 54f4512d67ca..0714e0db76f8 100644
--- a/pkgs/build-support/rust/hooks/cargo-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
@@ -32,4 +32,6 @@ cargoBuildHook() {
     echo "Finished cargoBuildHook"
 }
 
-buildPhase=cargoBuildHook
+if [ -z "${buildPhase-}" ]; then
+  buildPhase=cargoBuildHook
+fi
