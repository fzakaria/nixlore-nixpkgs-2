From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: add buildCanExecuteHost
Date: Fri, 10 Mar 2023 04:25:37 +0000
Message-ID: <220435.patch.ecd3b601fcc2@nixpkgs.nixlore.dev>
In-Reply-To: <220435@nixpkgs.nixlore.dev>
References: <220435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220435/commits/ecd3b601fcc23b4a8b76c4216b3c07bef7adb7ee
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds `stdenv.buildCanExecuteHost`, which is defined as:

  buildCanExecuteHost = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

By making the above expression referenceable by the nice short
string `stdenv.buildCanExecuteHost`, I hope people will find it more
convenient to type and therefore be more likely to use it instead of
`stdenv.buildPlatform==stdenv.hostPlatform`

I think that `stdenv.buildPlatform==stdenv.hostPlatform` is almost
always the wrong thing, and we should start discouraging it.  This
PR adds stdenv.buildCanExecuteHost, which is almost always what
should be used instead.

My buildfarm is a bunch of AMD Opterons.  I recently switched over
to expressing the `-march=` flag for them the correct way: by
creating a new local `buildPlatform` called `opteron` for them which
sets `gcc.arch="bdver1"` (and equivalent for `rustc`).

I have a few other `x86_64` machines which do not support the
`bdver1` instructions (mostly the AVX/SSE stuff).  So these machines
will segfault if you try to use an `opteron`-compiled `ffmpeg` on
them.  Therefore, I do two builds of nixpkgs for x86_64 in parallel:
one for `opteron` and one for `lib.systems.examples.gnu64` (which is
the "vanilla" `x86_64`).

Here's the problem:

```
  stdenv.buildPlatform != stdenv.hostPlatform
```

because

```
  opteron != lib.systems.examples.gnu64
```

... but this really a cross-compile from the perspective of
everything outside of `stdenv`.  Most packages that are doing an
equality-test between `buildPlatform` and `hostPlatform` really just
want to know if the build platform can execute host binaries --
usually because upstream's build machinery is broken in that case so
features have to be disabled.

Unfortunately we've established
`stdenv.buildPlatform==stdenv.hostPlatform` as the idiom for "is
this a cross compile?".  So I'd like to make it *more* convenient
for package authors to use `stdenv.buildPlatform.canExecute
stdenv.hostPlatform`, by making it less verbose for them to type.
---
 pkgs/stdenv/generic/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index cf194be92bd7..9b4043299787 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -77,6 +77,8 @@ let
 
   stdenv = (stdenv-overridable argsStdenv);
 
+  buildCanExecuteHost = buildPlatform.canExecute hostPlatform;
+
   # The stdenv that we are producing.
   in
     derivation (
@@ -138,7 +140,7 @@ let
         platforms = lib.platforms.all;
       };
 
-      inherit buildPlatform hostPlatform targetPlatform;
+      inherit buildPlatform hostPlatform targetPlatform buildCanExecuteHost;
 
       inherit extraNativeBuildInputs extraBuildInputs
         __extraImpureHostDeps extraSandboxProfile;
