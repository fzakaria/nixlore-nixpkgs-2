From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] php.buildComposerProject: add missing `COMPOSER_ROOT_VERSION` env var.
Date: Thu, 05 Oct 2023 20:48:08 +0000
Message-ID: <259255.patch.043a094c3bd1@nixpkgs.nixlore.dev>
In-Reply-To: <259255@nixpkgs.nixlore.dev>
References: <259255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259255/commits/043a094c3bd1b85742079a5c589beaaa5f7f47aa
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly required for vimeo/psalm
It doesn't harm anything to add it anyway
---
 pkgs/build-support/php/hooks/composer-repository-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/php/hooks/composer-repository-hook.sh b/pkgs/build-support/php/hooks/composer-repository-hook.sh
index 779f07347548..3aae1f9fa85d 100644
--- a/pkgs/build-support/php/hooks/composer-repository-hook.sh
+++ b/pkgs/build-support/php/hooks/composer-repository-hook.sh
@@ -17,6 +17,7 @@ composerRepositoryConfigureHook() {
     fi
 
     if [[ ! -f "composer.lock" ]]; then
+        COMPOSER_ROOT_VERSION="${version}" \
         composer \
             --no-ansi \
             --no-install \
