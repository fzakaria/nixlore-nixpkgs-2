From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: disable multiArch by default
Date: Sun, 02 Jul 2023 14:17:54 +0000
Message-ID: <240860.c1616679180@nixpkgs.nixlore.dev>
In-Reply-To: <240860@nixpkgs.nixlore.dev>
References: <240860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240860#issuecomment-1616679180
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that the sparrow package doesn't need `multiPkgs`. The native code is 64-bit.

```
diff --git a/pkgs/applications/blockchains/sparrow/fhsenv.nix b/pkgs/applications/blockchains/sparrow/fhsenv.nix
index 26bf9da0b85..16ec980ab00 100644
--- a/pkgs/applications/blockchains/sparrow/fhsenv.nix
+++ b/pkgs/applications/blockchains/sparrow/fhsenv.nix
@@ -13,9 +13,7 @@ buildFHSEnv {
     pcsclite
   ];

-  multiPkgs = pkgs: with pkgs; [
-    pcsclite
-  ];
+  multiArch = false;

   extraInstallCommands = ''
     mkdir -p $out/share
```
