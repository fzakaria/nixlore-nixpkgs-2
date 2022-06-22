From: "Michael Auchter" <a@phire.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] hare: set HARECACHE in setupHook
Date: Wed, 22 Jun 2022 16:23:50 +0000
Message-ID: <178594.patch.5453969a2a1a@nixpkgs.nixlore.dev>
In-Reply-To: <178594@nixpkgs.nixlore.dev>
References: <178594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178594/commits/5453969a2a1aa738c2a2a6089b3aa8a83193d44c
X-GitHub-Login: auchter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If HARECACHE is unset, it hare will default to attempting to cache files
relative to $HOME, which isn't writable during a build. Set HARECACHE to
a suitable location so packages that are built with hare don't have to
manually handle this.
---
 pkgs/development/compilers/hare/setup-hook.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/hare/setup-hook.sh b/pkgs/development/compilers/hare/setup-hook.sh
index d2d2c34354d6..999b91df122f 100644
--- a/pkgs/development/compilers/hare/setup-hook.sh
+++ b/pkgs/development/compilers/hare/setup-hook.sh
@@ -1,3 +1,5 @@
+export HARECACHE="$NIX_BUILD_TOP/.harecache"
+
 addHarepath () {
     for haredir in third-party stdlib; do
         if [[ -d "$1/src/hare/$haredir" ]]; then
