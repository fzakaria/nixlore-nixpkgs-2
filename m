From: "ettom" <36895504+ettom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapserver: Fix per-stream sampleFormat/codec opts
Date: Mon, 17 Jul 2023 19:50:20 +0000
Message-ID: <244040.patch.529a2780f016@nixpkgs.nixlore.dev>
In-Reply-To: <244040@nixpkgs.nixlore.dev>
References: <244040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244040/commits/529a2780f016922f43d73749ffb9ab60a072963f
X-GitHub-Login: ettom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/snapserver.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
index dbab741bf6fc..70aed5cb7576 100644
--- a/nixos/modules/services/audio/snapserver.nix
+++ b/nixos/modules/services/audio/snapserver.nix
@@ -37,6 +37,7 @@ let
         "&${key}=${value}";
     in
       "--stream.stream=\"${opt.type}://" + os opt.location + "?" + os' "name=" name
+        + os' "&sampleformat=" opt.sampleFormat + os' "&codec=" opt.codec
         + concatStrings (mapAttrsToList flatten opt.query) + "\"";
 
   optionalNull = val: ret:
