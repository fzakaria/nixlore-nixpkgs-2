From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnugrep: enable parallel build and tests
Date: Wed, 07 Jun 2023 22:28:38 +0000
Message-ID: <236229.c1581596076@nixpkgs.nixlore.dev>
In-Reply-To: <236229@nixpkgs.nixlore.dev>
References: <236229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236229#issuecomment-1581596076
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `gnugrep: disable tests x86_64-darwin` to disable tests on `x86_64-darwin` as:

```diff
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -33 +33,2 @@ stdenv.mkDerivation {
-  doCheck = !stdenv.isCygwin && !stdenv.isFreeBSD;
+  # x86_64-darwin: fails 'stack-overflow' tests on Rosetta 2 emulator
+  doCheck = !stdenv.isCygwin && !stdenv.isFreeBSD && !(stdenv.isDarwin && stdenv.hostPlatform.isx86_64);
```
