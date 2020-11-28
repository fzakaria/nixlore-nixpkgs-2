From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] something is wrong with the stdenv
Date: Sat, 28 Nov 2020 14:47:06 +0000
Message-ID: <105233.patch.773e80f4232f@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233/commits/773e80f4232fb2f38c84b56d2dddfc5df0907f65
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 8b8e2d834d6e..0f9a236b04c8 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1097,6 +1097,7 @@ installPhase() {
     runHook postInstall
 }
 
+declare -a fixupOutputHooks=()
 
 # The fixup phase performs generic, package-independent stuff, like
 # stripping binaries, running patchelf and setting
