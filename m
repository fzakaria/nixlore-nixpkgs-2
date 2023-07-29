From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,ungoogled-chromium: fix ofborg maintainer pings
Date: Sat, 29 Jul 2023 17:32:31 +0000
Message-ID: <245762.c1656801092@nixpkgs.nixlore.dev>
In-Reply-To: <245762@nixpkgs.nixlore.dev>
References: <245762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245762#issuecomment-1656801092
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing this change isn't really straight forward, yeah.
I didn't really think of adding instructions, sorry for that.

As mentioned in multiple places, ofborg uses `builtins.unsafeGetAttrPos` for a bunch of attr names, including, but not limited to, `version`[^1].

Without this patch:
```bash
❯ nix repl -f "<nixpkgs>"
Welcome to Nix 2.15.1. Type :? for help.

Loading installable ''...
Added 19765 variables.
nix-repl> builtins.unsafeGetAttrPos "version" chromium
{ column = 10; file = "/nix/store/nhk2gnp8jf1xshlym3g63m6k7v35p21h-source/pkgs/applications/networking/browsers/chromium/default.nix"; line = 160; }

nix-repl> builtins.unsafeGetAttrPos "version" ungoogled-chromium
{ column = 10; file = "/nix/store/nhk2gnp8jf1xshlym3g63m6k7v35p21h-source/pkgs/applications/networking/browsers/chromium/default.nix"; line = 160; }
```
Note that it does not return `null`, but instead the `default.nix`.
This is because of the `inherit`, which loses the "pointer".
If we kept the weird `builtins.removeAttrs` logic together with `lib.fromJSON upstream-info.json`, is would return `null`.
Which is why we have to use a `.nix` instead.

With this patch:
```bash
❯ nix repl -f .
Welcome to Nix 2.15.1. Type :? for help.

Loading installable ''...
Added 19832 variables.
nix-repl> builtins.unsafeGetAttrPos "version" chromium           
{ column = 5; file = "/home/me/dev/NixOS/nixpkgs/pkgs/applications/networking/browsers/chromium/upstream-info.nix"; line = 46; }

nix-repl> builtins.unsafeGetAttrPos "version" ungoogled-chromium
{ column = 5; file = "/home/me/dev/NixOS/nixpkgs/pkgs/applications/networking/browsers/chromium/upstream-info.nix"; line = 63; }
```
---

The actual ofborg thingy can be tested by running the following in a git clone of https://github.com/NixOS/ofborg -- instructions mostly copied from https://github.com/NixOS/nixpkgs/pull/219821#issuecomment-1455961453

Pointing ofborg to the local nixpkgs checkout:
```diff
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
Populating the diff:
```
❯ echo '[["chromium"]]' > changedattrs.json
❯ echo '["pkgs/applications/networking/browsers/chromium/upstream-info.nix"]' > changedpaths.json
```
Running the script:
```
❯ nix-instantiate ofborg/src/maintainers.nix --arg changedattrsjson ./changedattrs.json --arg changedpathsjson ./changedpaths.json --eval
{ networkexception = <CODE>; primeos = <CODE>; thefloweringash = <CODE>; }
```
Without this PR, on the current nixpkgs master branch and telling ofborg that some change to the `update-info.json` happened, ofborg would simply not return anything:
```
❯ echo '["pkgs/applications/networking/browsers/chromium/upstream-info.json"]' > changedpaths.json
{ }
```
Which is why ofborg did not ping maintainers for version bumps in the past, at least those, that only touch the `upstream-info.json` and nothing else.

---

I am a quite tired; sorry if this doesn't make all that much sense.
But feel free to ask if I should clear up something or elaborate/rephrase.

[^1]: https://github.com/NixOS/ofborg/blob/cda5aa2ac77a70bb5660d8d5614a640aacbe7523/ofborg/src/maintainers.nix#L50-L66
