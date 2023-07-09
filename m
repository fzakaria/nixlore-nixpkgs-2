From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-archive: init at 0.1.14
Date: Sun, 09 Jul 2023 01:05:11 +0000
Message-ID: <242304.rc1257393114@nixpkgs.nixlore.dev>
In-Reply-To: <242304.rc1257383047@nixpkgs.nixlore.dev>
References: <242304@nixpkgs.nixlore.dev> <242304.rc1257383047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242304#discussion_r1257393114
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/fuse-archive/default.nix b/pkgs/tools/filesystems/fuse-archive/default.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, pkgs

There is not a written reason for this. But I can think in a few:

1. `pkgs` encompass all the packages of Nixpkgs, indirectly bringing them to the scope of your expression. Although Nix evaluates things lazily, it is not an elegant thing to do.
2. An expression shall be "self explanatory", without surprises.
    Pulling things from `pkgs` in the middle of the code is not clean. 
3. It makes more difficult to customize the function.

   I can give an example I bumped before knowing NixOS. IIRC a long time ago a certain version of [qemu](https://www.qemu.org/) employed a very specific set of undocumented GCC extensions in its code.
Because of it, when the distro I used at that time upgraded GCC to a major version (removing the older one), qemu could not be built (because this new GCC removed that extensions).

   In Nixpkgs this problem can be easily solved by a code like this:

   ```nix
       qemu = callPackage ./qemu.nix { stdenv = olderGccStdenv; };  
   ```

   However, this is possible only if `stdenv` is an explicit parameter of qemu.nix:

   ```nix
      { lib, stdenv, fetchurl, pka, pkb, pkc, . . . }
   ```

   If you "hide" stdenv under `pkgs.stdenv`, then it is impossible to "downgrade" it.
