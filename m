From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse.tools.synadm: 0.40 -> 0.41.2
Date: Mon, 01 May 2023 13:04:33 +0000
Message-ID: <229179.r1407579176@nixpkgs.nixlore.dev>
In-Reply-To: <229179@nixpkgs.nixlore.dev>
References: <229179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229179#pullrequestreview-1407579176
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Validated (extremely basic) functionality via `result/bin/synadm version` on `x86_64-linux` :+1: 

PS: Considering there has been some time between the release and your bump (not judging!) and you are the only maintainer, you might be interested in adding `nix-update-script` so @r-ryantm can try to pick this up in the future:

```diff
diff --git a/pkgs/servers/matrix-synapse/tools/synadm.nix b/pkgs/servers/matrix-synapse/tools/synadm.nix
index 77117a674ce..91efac65b60 100644
--- a/pkgs/servers/matrix-synapse/tools/synadm.nix
+++ b/pkgs/servers/matrix-synapse/tools/synadm.nix
@@ -1,4 +1,5 @@
 { lib
+, nix-update-script
 , python3
 }:
 
@@ -28,6 +29,8 @@ python3.pkgs.buildPythonApplication rec {
     runHook postCheck
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Command line admin tool for Synapse";
     longDescription = ''
```

(Verified this works by going back one commit and got the same diff/hash)

https://r.ryantm.com/log/matrix-synapse-tools.synadm/2023-04-26.log

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
