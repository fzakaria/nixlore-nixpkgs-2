From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: do not pass `__contentAddressed = false` as environment variable
Date: Tue, 02 May 2023 22:04:23 +0000
Message-ID: <229547.c1532213609@nixpkgs.nixlore.dev>
In-Reply-To: <229547@nixpkgs.nixlore.dev>
References: <229547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229547#issuecomment-1532213609
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed typo.

Tested CA-by-default system configure as:

```diff
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -61,6 +61,7 @@ let

     contentAddressedByDefault = mkMassRebuild {
       feature = "set `__contentAddressed` to true by default";
+      default = true;
     };

     allowAliases = mkOption {
```

`node` does not fail to load it's image:

```
$ nix shell -f. nodejs
$ node
Welcome to Node.js v18.16.0.
Type ".help" for more information.
>
```
