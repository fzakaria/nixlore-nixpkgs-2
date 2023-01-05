From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/modules: hide _module.args docs
Date: Thu, 05 Jan 2023 02:03:59 +0000
Message-ID: <209125.patch.09321e3523ec@nixpkgs.nixlore.dev>
In-Reply-To: <209125@nixpkgs.nixlore.dev>
References: <209125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209125/commits/09321e3523ecde90cd801570bea01ec3864d4056
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately we can't unconditionally make this text markdown without
impacting downstream users of docs generation (as noted in #175586).
hide it entirely until the transition is complete.
---
 lib/modules.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index a9ed2f59d6d4..cea34b0d8436 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -157,6 +157,11 @@ rec {
             ${if prefix == []
               then null  # unset => visible
               else "internal"} = true;
+            # TODO: hidden during the markdown transition to not expose downstream
+            # users of the docs infra to markdown if they're not ready for it.
+            # we don't make this visible conditionally because it can impact
+            # performance (https://github.com/NixOS/nixpkgs/pull/208407#issuecomment-1368246192)
+            visible = false;
             # TODO: Change the type of this option to a submodule with a
             # freeformType, so that individual arguments can be documented
             # separately
