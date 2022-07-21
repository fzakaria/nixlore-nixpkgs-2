From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib: introduce symbols.NOCHROOT
Date: Thu, 21 Jul 2022 09:06:35 +0000
Message-ID: <182320.patch.69678f2e2188@nixpkgs.nixlore.dev>
In-Reply-To: <182320@nixpkgs.nixlore.dev>
References: <182320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182320/commits/69678f2e21884bff65ce76a1932da2749edc474d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea is that this symbol can be passed as an alternative value to
the various vendorSha256 in nixpkgs, and tell then to set `__noChroot =
true` on the derivation instead of using FOD.

This is not meant to be used in nixpkgs itself, but helps third-party
usage quite a bit in terms of usability.
---
 lib/symbols.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/lib/symbols.nix b/lib/symbols.nix
index 3ee9543136d0..e396fd02cdc4 100644
--- a/lib/symbols.nix
+++ b/lib/symbols.nix
@@ -14,4 +14,16 @@ rec {
     { __toString = _: description; };
 
   # ---- list of global symbols ----
+
+  /* NOCHROOT is an argument that can be passed to various derivation
+     constructors in nixpkgs and tell them to disable the Nix build sandbox
+     instead of using a pre-computed Hash when fetching dependencies.
+
+     For "__noChroot = true" to work on derivations, Nix has to be configured
+     with "sandbox = relaxed".
+
+     NOTE: This argument should never be used by nixpkgs packages themselves
+           and is only meant for third-party usage.
+  */
+  NOCHROOT = mkSymbol "no-chroot";
 }
