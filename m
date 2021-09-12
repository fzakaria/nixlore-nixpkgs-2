From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.generators.toINI: serialize derivations to string
Date: Sun, 12 Sep 2021 04:27:31 +0000
Message-ID: <137471.patch.f882fbcee0b0@nixpkgs.nixlore.dev>
In-Reply-To: <137471@nixpkgs.nixlore.dev>
References: <137471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137471/commits/f882fbcee0b076fd6f964643af9d5ae690c610c7
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the common case when passing a derivation, we want to access the
store path.
---
 lib/generators.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/generators.nix b/lib/generators.nix
index e1c7e8737d73..0cec4d2dd620 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -35,6 +35,8 @@ rec {
           ("generators.mkValueStringDefault: " +
            "${t} not supported: ${toPretty {} v}");
     in   if isInt      v then toString v
+    # convert derivations to store paths
+    else if lib.isDerivation v then toString v
     # we default to not quoting strings
     else if isString   v then v
     # isString returns "1", which is not a good default
