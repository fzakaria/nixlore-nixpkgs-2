From: "Cody Hiar" <cody@hiar.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Add example error message.
Date: Tue, 28 Jun 2022 21:18:18 +0000
Message-ID: <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
In-Reply-To: <179489@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489/commits/3c2cd351d49041373a74897472e905b38697489f
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/fetchers.chapter.md | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
index f4c81d4d269d..947afe8e9fdb 100644
--- a/doc/builders/fetchers.chapter.md
+++ b/doc/builders/fetchers.chapter.md
@@ -39,7 +39,11 @@ fetchurl {
 
 Use the resulting error message to determine the correct hash.
 
-<error message here>
+```
+error: hash mismatch in fixed-output derivation '/path/to/my.drv':
+         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
+            got:    sha256-RApQUm78dswhBLC/rfU9y0u6pSAzHceIJqgmetRD24E=
+```
 
 A similar problem arises while testing changes to a fetcher's implementation. If the output of the derivation already exists in the Nix store, test failures can go undetected. The [`invalidateFetcherByDrvHash`](#tester-invalidateFetcherByDrvHash) function helps prevent reusing cached derivations.
 
