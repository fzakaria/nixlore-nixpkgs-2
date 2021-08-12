From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/licenses: add warning about deprecated licenses being used
Date: Thu, 12 Aug 2021 03:27:42 +0000
Message-ID: <133580.patch.b06f36e7424e@nixpkgs.nixlore.dev>
In-Reply-To: <133580@nixpkgs.nixlore.dev>
References: <133580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133580/commits/b06f36e7424e233e41373e9b0a85c01d23698caa
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 57939308c3a3..b3e3bd0d17f0 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -14,10 +14,12 @@ lib.mapAttrs (lname: lset: let
       then license // { url = "https://spdx.org/licenses/${license.spdxId}.html"; }
       else license;
     applyRedistributable = license: { redistributable = license.free; } // license;
+    applyDeprecated = license: if license ? "deprecated" && license.deprecated then builtins.trace "Deprecated license ${license.shortName} used" license else license;
   in lib.pipe licenseDeclaration [
     applyDefaults
     applySpdx
     applyRedistributable
+    applyDeprecated
   ];
 in mkLicense lset) ({
   /* License identifiers from spdx.org where possible.
