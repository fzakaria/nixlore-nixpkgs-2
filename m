From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: hack to make ofborg maintainer pings work again
Date: Mon, 06 Mar 2023 11:28:13 +0000
Message-ID: <219821.c1455961453@nixpkgs.nixlore.dev>
In-Reply-To: <219821@nixpkgs.nixlore.dev>
References: <219821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219821#issuecomment-1455961453
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, just tested this against ofborg locally (with the following change):
``` diff
diff --git a/ofborg/src/maintainers.nix b/ofborg/src/maintainers.nix
index c519725..dbc861e 100644
--- a/ofborg/src/maintainers.nix
+++ b/ofborg/src/maintainers.nix
@@ -1,6 +1,6 @@
 { changedattrsjson, changedpathsjson }:
 let
-  pkgs = import ./. {};
+  pkgs = import ../../../nixpkgs {};
 
   changedattrs = builtins.fromJSON (builtins.readFile changedattrsjson);
   changedpaths = builtins.fromJSON (builtins.readFile changedpathsjson);
```
```
$ echo '[["element-web"]]' > changedattrs.json
$ echo '["pkgs/applications/networking/instant-messengers/element/pin.nix"]' > changedpaths.json
```
`~/Projects/nixpkgs` points to `master`:
```
$ nix-instantiate ofborg/src/maintainers.nix --arg changedattrsjson ./changedattrs.json --arg changedpathsjson ./changedpaths.json --eval
{ }
```
`~/Projects/nixpkgs` points to this branch:
```
$ nix-instantiate ofborg/src/maintainers.nix --arg changedattrsjson ./changedattrs.json --arg changedpathsjson 
./changedpaths.json --eval
{ dali99 = <CODE>; ekleog = <CODE>; fadenb = <CODE>; ma27 = <CODE>; mguentner = <CODE>; ralith = <CODE>; sumnerevans = <CODE>; }
```
