From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Tue, 26 Oct 2021 21:10:51 +0000
Message-ID: <141684.c952329956@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-952329956
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**PLEASE** somebody tell me whats wrong with the following (I think I'm just spoofing the version number):
```
git clone --branch staging-what --depth 1 https://github.com/mohe2015/nixpkgs.git
cd nixpkgs
git remote add upstream https://github.com/NixOS/nixpkgs.git
git fetch --depth 1 upstream staging-next
git checkout upstream/staging-next
nix-build --max-jobs 32 . -A peertube
# fails with EPIPE (tested two times)


git checkout staging-what
git diff upstream/staging-next
```
```diff

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 16f3e4c7..fef8dbac 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -22,10 +22,10 @@ with lib;
 
 stdenv.mkDerivation (rec {
   pname = "coreutils";
-  version = "9.0";
+  version = "8.32";
 
   src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.xz";
+    url = "mirror://gnu/${pname}/${pname}-9.0.tar.xz";
     sha256 = "sha256-zjCs30pBvFuzDdlV6eqnX6IWtOPesIiJ7TJDPHs7l84=";
   };

```
```
nix-build --max-jobs 32 . -A peertube
/nix/store/fydqiz1z0mx2fmrfawzhi4sxjyvcwfaz-peertube-3.4.1
```
And if you think this would be correct (that faking the version number fixes the issue) please send me your ssh public key (if you are a nixpkgs-committer (preferably I already know you a bit)) (preferably via matrix @moritz.hedtke:matrix.org but then answer here) and I can give you access to a builder that contains the cached result at hetzner I rented (and that I will delete afterwards so no worries)
