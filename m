From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: add `definitionsWithLocations` to evaluated options
Date: Mon, 05 Sep 2022 10:19:41 +0000
Message-ID: <189836.patch.9f22df9a7f57@nixpkgs.nixlore.dev>
In-Reply-To: <189836@nixpkgs.nixlore.dev>
References: <189836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189836/commits/9f22df9a7f575a172bfd222e9c01296bc9df3e6d
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This attr provides the location of each definition.

This is particularly useful for introspecting options of type
`attrsOf`. E.g., it allows finding the location of a systemd
service definition by parsing
`options.systemd.services.definitionsWithLocations`.
---
 lib/modules.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index d3a7fac82c4a..b6751d17f8f4 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -720,6 +720,7 @@ rec {
         inherit (res.defsFinal') highestPrio;
         definitions = map (def: def.value) res.defsFinal;
         files = map (def: def.file) res.defsFinal;
+        definitionsWithLocations = res.defsFinal;
         inherit (res) isDefined;
         # This allows options to be correctly displayed using `${options.path.to.it}`
         __toString = _: showOption loc;
