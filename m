From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] doc/hooks/waf.section.md: update
Date: Thu, 07 Sep 2023 12:48:08 +0000
Message-ID: <253854.patch.9679a1216ecb@nixpkgs.nixlore.dev>
In-Reply-To: <253854@nixpkgs.nixlore.dev>
References: <253854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253854/commits/9679a1216ecb95b1b4b4f93a21d7b220307b17a7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change wafConfigureFlags to configureFlags
- explain wafFlags
---
 doc/hooks/waf.section.md | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
index 8dc78121cd9d..5e79b8bb3066 100644
--- a/doc/hooks/waf.section.md
+++ b/doc/hooks/waf.section.md
@@ -12,13 +12,9 @@ Location of the `waf` tool. It defaults to `./waf`, to honor software projects t
 
 If `wafPath` doesn't exist, then `waf.hook` will copy the `waf` provided from Nixpkgs to it.
 
-### `wafConfigureFlags` {#wafConfigureFlags}
-
-Controls the flags passed to waf tool during configure phase.
-
 ### `wafFlags` {#wafFlags}
 
-Controls the flags passed to waf tool during build and install phases.
+Controls the flags passed to waf tool during build and install phases. For settings specific to build or install phases, use `buildFlags` or `installFlags` respectively.
 
 ### `dontAddWafCrossFlags` {#dontAddWafCrossFlags}
 
@@ -41,6 +37,7 @@ When set to true, don't use the predefined `wafInstallPhase`.
 The following variables commonly used by `stdenv.mkDerivation` are also honored by `waf.hook`.
 
 - `prefixKey`
+- `configureFlags`
 - `configureTargets`
 - `enableParallelBuilding`
 - `enableParallelInstalling`
