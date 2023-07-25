From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `nodePackages."@bitwarden/cli"`
Date: Tue, 25 Jul 2023 13:46:03 +0000
Message-ID: <245337.c1649878911@nixpkgs.nixlore.dev>
In-Reply-To: <245337@nixpkgs.nixlore.dev>
References: <245337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245337#issuecomment-1649878911
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like the bitwarden-cli entry disappeared

It still exists for me, is there some way I can reproduce this?

that aside, this works

```patch
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -25,6 +25,17 @@ final: prev: {
     '';
   };
 
+  "@bitwarden/cli" = prev."@bitwarden/cli".override {
+    nativeBuildInputs = [
+      pkgs.pkg-config
+    ];
+    buildInputs = [
+      pkgs.cairo
+      pkgs.pango
+      pkgs.pixman
+    ];
+  };
+
   "@electron-forge/cli" = prev."@electron-forge/cli".override {
     buildInputs = [ final.node-gyp-build ];
   };
```

I'm not submiting this as a PR since we probably shouldn't do this if bitwarden-cli is still intended to be used
