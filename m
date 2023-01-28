From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.39 -> 2.40
Date: Sat, 28 Jan 2023 08:17:26 +0000
Message-ID: <211126.c1407329040@nixpkgs.nixlore.dev>
In-Reply-To: <211126@nixpkgs.nixlore.dev>
References: <211126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211126#issuecomment-1407329040
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed wrappers as:

```diff
--- a/pkgs/development/tools/misc/binutils/libbfd.nix
+++ b/pkgs/development/tools/misc/binutils/libbfd.nix
@@ -8,6 +8,7 @@ stdenv.mkDerivation {

   dontUnpack = true;
   dontBuild = true;
+  dontInstall = true;
   propagatedBuildInputs = [
     binutils-unwrapped-all-targets.dev
     binutils-unwrapped-all-targets.lib
```
