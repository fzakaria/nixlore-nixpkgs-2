From: "Ellie Hermaszewska" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/57] haskellPackages.language-docker: remove obsolete fix
Date: Fri, 05 Nov 2021 06:45:10 +0000
Message-ID: <144707.patch.a744a7413d10@nixpkgs.nixlore.dev>
In-Reply-To: <144707@nixpkgs.nixlore.dev>
References: <144707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144707/commits/a744a7413d107078764fd8279df7bf0dc2d8ced1
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fc60ae1643ac..d81c32cc7b51 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2008,13 +2008,6 @@ EOT
   # 2021-08-18: streamly-posix was released with hspec 2.8.2, but it works with older versions too.
   streamly-posix = doJailbreak super.streamly-posix;
 
-  # https://github.com/hadolint/language-docker/issues/72
-  language-docker_10_2_0 = overrideCabal super.language-docker_10_2_0 (drv: {
-    testFlags = (drv.testFlags or []) ++ [
-      "--skip=/Language.Docker.Integration/parse"
-    ];
-  });
-
   # 2021-09-06: hadolint depends on language-docker >= 10.1
   hadolint = super.hadolint.override {
     language-docker = self.language-docker_10_2_0;
