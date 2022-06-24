From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: change allowedRequisites default from null to []
Date: Fri, 24 Jun 2022 05:46:35 +0000
Message-ID: <178831.patch.b3131b470ca5@nixpkgs.nixlore.dev>
In-Reply-To: <178831@nixpkgs.nixlore.dev>
References: <178831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178831/commits/b3131b470ca55293c732b2bb385123cd0545ede8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this commit broke eval for your package:

1. I apologize!

2. Please try adding `allowedRequisites=null` to your fetcher.

3. If (2) does not work, do not hesitate to revert this commit and
   ping @a-m-joseph to let me know I need to investigate.
---
 pkgs/build-support/fetchgit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 84f2278db299..e3a00c04d01a 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -28,7 +28,7 @@ in
   # needed for netrcPhase
   netrcImpureEnvVars ? []
 , meta ? {}
-, allowedRequisites ? null
+, allowedRequisites ? []
 }:
 
 /* NOTE:
