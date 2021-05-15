From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib: add systems.tier{1,2}
Date: Sat, 15 May 2021 14:31:09 +0000
Message-ID: <123117.patch.27ddef474865@nixpkgs.nixlore.dev>
In-Reply-To: <123117@nixpkgs.nixlore.dev>
References: <123117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123117/commits/27ddef474865b24d157e052142b97bb41363201d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the list of systems that we support as tier 1 and tier 2 available
to the user.
---
 lib/systems/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 21b00374da47..40cc7b1a97d0 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -9,6 +9,20 @@ rec {
   examples = import ./examples.nix { inherit lib; };
   architectures = import ./architectures.nix { inherit lib; };
 
+  # List of all our tier 1 systems
+  tier1 = [
+    "x86_64-linux"
+  ];
+
+  # List of all our tier 2 systems
+  tier2 = [
+    "aarch64-linux"
+    "x86_64-darwin"
+  ];
+
+  # TODO: all the other tiers and systems
+  # See https://github.com/NixOS/rfcs/blob/fd559bdb8276901711e8813cbbf45a1f02578833/rfcs/0046-platform-support-tiers.md
+
   # Elaborate a `localSystem` or `crossSystem` so that it contains everything
   # necessary.
   #
