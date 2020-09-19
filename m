From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add nodePackages vega-cli and vega-lite
Date: Sat, 19 Sep 2020 14:49:42 +0000
Message-ID: <97908.c695225347@nixpkgs.nixlore.dev>
In-Reply-To: <97908@nixpkgs.nixlore.dev>
References: <97908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97908#issuecomment-695225347
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MMesch after fixing once more the indentation, please apply this patch:

```patch
diff --git i/pkgs/development/node-packages/default.nix w/pkgs/development/node-packages/default.nix
index 71b9bd77411..8d8d9fc89ae 100644
--- i/pkgs/development/node-packages/default.nix
+++ w/pkgs/development/node-packages/default.nix
@@ -181,6 +181,8 @@ let
         # https://sharp.pixelplumbing.com/install
         vips
 
+        libsecret
+        self.node-gyp-build
         self.node-pre-gyp
       ];
     };
```

And commit it as: `joplin: fix build by adding libsecret and node-gyp-build`.

It's not related to your PR, but these are new deps that your update to all of node packages require - since you ran `./generate.sh`.
