From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] honk: fix filename in `postPatch`
Date: Sat, 19 Aug 2023 08:02:02 +0000
Message-ID: <250132.patch.7e0f47ff1181@nixpkgs.nixlore.dev>
In-Reply-To: <250132@nixpkgs.nixlore.dev>
References: <250132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250132/commits/7e0f47ff118108eaf143341daebd8211799321b3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/honk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/honk/default.nix b/pkgs/servers/honk/default.nix
index 4e956a36b4d2..a6f26dea7396 100644
--- a/pkgs/servers/honk/default.nix
+++ b/pkgs/servers/honk/default.nix
@@ -18,7 +18,7 @@ buildGoModule rec {
   # working out of the box. This value can be overriden by the user, by
   # providing the `-viewdir` parameter in the command line.
   postPatch = ''
-    substituteInPlace honk.go --replace \
+    substituteInPlace main.go --replace \
       "var viewDir = \".\"" \
       "var viewDir = \"$out/share/honk\""
   '';
