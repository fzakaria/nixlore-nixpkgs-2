From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release-notes: Mention xserver config render order change
Date: Wed, 23 Jun 2021 00:15:20 +0000
Message-ID: <127848.patch.576f48b9da19@nixpkgs.nixlore.dev>
In-Reply-To: <127848@nixpkgs.nixlore.dev>
References: <127848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127848/commits/576f48b9da1961b56a3f6b817d2212b28fd7c950
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index e3e7bce9160a..d79cbdc0855a 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -14,7 +14,10 @@
 
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
-<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
+- The setting [`services.xserver.config`](#opt-services.xserver.config) now has a changed order, so that if the user sets this option, their config is rendered _after_ NixOS's default Xorg config.
+  This is because in `xorg.conf`, later sections have precedence, and we usually want the user section to take precedence (otherwise the user settings may be silently ignored, see example from [#127166](https://github.com/NixOS/nixpkgs/pull/127166)).
+
+  There may be unlikely user configurations that rely on the user config being overridden. If you have such a config, use `services.xserver.config = lib.mkBefore ...` on your config to invoke the old behaviour.
 
 - Create the first release note entry in this section!
 
