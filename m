From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: use sh instead of /bin/sh by default
Date: Fri, 03 Dec 2021 10:25:35 +0000
Message-ID: <120501.c985402226@nixpkgs.nixlore.dev>
In-Reply-To: <120501@nixpkgs.nixlore.dev>
References: <120501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120501#issuecomment-985402226
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git bisect pointed me at this commit. Did not try the revert yet. I think `/bin/sh` comes from `cosmopolitan/defaukt.nix` file: `preBuild = ''makeFlagsArray=( SHELL=/bin/sh ...`.

To get more detail I had to apply this one-liner:

```diff
--- a/pkgs/development/libraries/cosmopolitan/default.nix
+++ b/pkgs/development/libraries/cosmopolitan/default.nix
@@ -14,6 +14,8 @@ gcc9Stdenv.mkDerivation rec {
   postPatch = ''
     patchShebangs build/
     rm -r third_party/gcc
+
+    substituteInPlace build/rules.mk --replace '@$(COMPILE)' '$(COMPILE)'
   '';

   dontConfigure = true;
```

Attaching full build.log: 
[cosmopolitan-0.3-build.log](https://github.com/NixOS/nixpkgs/files/7648648/cosmopolitan-0.3-build.log)

`ar` calls have very long commands. I agree we probably crossded the limit with some minor environment change.
