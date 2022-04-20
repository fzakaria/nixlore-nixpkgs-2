From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "bottles: cleanup"
Date: Wed, 20 Apr 2022 21:38:12 +0000
Message-ID: <169480.c1104478070@nixpkgs.nixlore.dev>
In-Reply-To: <169480@nixpkgs.nixlore.dev>
References: <169480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169480#issuecomment-1104478070
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 that's why I add `pasthru.UpdateScript`
However, you can manually check it's worked before:
``` console
$ git checkout 939acfebcd0bdec7f5fbcbc31dbe14e8af39910e # commit before "cleanup"
$ nix-shell maintainers/scripts/update.nix --argstr package bottles
Going to be running update for following packages:

 - bottles-2022.4.14-trento-1

Press Enter key to continue...

Running update for:
 - bottles-2022.4.14-trento-1: UPDATING ...
 - bottles-2022.4.14-trento-1: DONE.

Packages updated!

```
``` diff
$ git diff pkgs/applications/misc/bottles/default.nix
diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
index f4e1e50347a..b008638ac38 100644
--- a/pkgs/applications/misc/bottles/default.nix
+++ b/pkgs/applications/misc/bottles/default.nix
@@ -20,8 +20,8 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "bottles";
-  version = "2022.4.14-trento-1";
-  sha256 = "16cb01fhxa64f8fadwpr0mawfmchig6xlbx20mz4q9yh5fnagywj";
+  version = "2022.4.14-trento-2";
+  sha256 = "0w1dc8f7pxvfriy552a1s9hxk32zxgsni6d9zid0zy0f105vyfpb";
   # Note: Update via pkgs/applications/misc/bottles/update.py
   # mostly copypasted from pkgs/applications/networking/instant-messengers/telegram/tdesktop/update.py

```
``` console
$ git checkout . # for reset all chenges made by update before
$ git checkout a08498a0cd8751e4427a2f4729c76eb1cf152e14 # "cleanup" commit
$ nix-shell maintainers/scripts/update.nix --argstr package bottles
Going to be running update for following packages:

 - bottles-2022.4.14-trento-1

Press Enter key to continue...

Running update for:
 - bottles-2022.4.14-trento-1: UPDATING ...
 - bottles-2022.4.14-trento-1: DONE.

Packages updated!

$ git diff pkgs/applications/misc/bottles/default.nix
```
Yes, after "cleanup" commit update does nothing
