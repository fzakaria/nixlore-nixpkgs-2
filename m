From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] licenses: mark issl 'free' for inclusion in channels
Date: Thu, 04 Feb 2021 10:31:13 +0000
Message-ID: <111892.patch.8177390096c6@nixpkgs.nixlore.dev>
In-Reply-To: <111892@nixpkgs.nixlore.dev>
References: <111892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111892/commits/8177390096c6a42b1f59624d53ec5d2ad1b0d127
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ISSL license is currently only used for Intel MKL. Motivation
to permit this license in Hydra builds:

- Improves performance for many numerical and machine learning libraries.
- The license allows redistribution:
  https://software.intel.com/content/www/us/en/develop/articles/end-user-license-agreement.html#inpage-nav-3
- MKL is distributed by many other software distributions, such as
  Debian, Ubuntu, and Anaconda.
---
 lib/licenses.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 830cb95aff94..3c01964e5b01 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -460,7 +460,8 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
   issl = {
     fullName = "Intel Simplified Software License";
     url = "https://software.intel.com/en-us/license/intel-simplified-software-license";
-    free = false;
+    # Note: we currently consider these "free" for inclusion in the
+    # channel.
   };
 
   lgpl2Only = spdx {
