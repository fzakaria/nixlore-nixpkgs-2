From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Thu, 06 Jan 2022 02:08:01 +0000
Message-ID: <153665.rc779254414@nixpkgs.nixlore.dev>
In-Reply-To: <153665.patch.d675eefdb0b4@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.patch.d675eefdb0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r779254414
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -57,109 +64,56 @@ stdenv.mkDerivation rec {
> [...]
> -        patchelf --set-rpath "$out/lib:$libPath" {} \;
> -
> -      cd lib
> -      libGLname=$(echo libGL.so*)
> -      ln -s $libGLname libGL.so
> -      ln -s $libGLname libGL.so.1
> +      cd $out/lib
> +      ln -s libPrlWl.so.1.0.0 libPrlWl.so.1

Building on x86_64-linux failed with the following error:

```
autoPatchelfHook could not satisfy dependency libPrlDRI.so.1 wanted by /nix/store/fz12kkkd0x1996760g9m9ypzy57r296b-prl-tools-17.1.1-51537/lib/libGL.so.1.0.0
autoPatchelfHook could not satisfy dependency libgbm.so.1 wanted by /nix/store/fz12kkkd0x1996760g9m9ypzy57r296b-prl-tools-17.1.1-51537/lib/libGL.so.1.0.0
autoPatchelfHook could not satisfy dependency libGL.so.1 wanted by /nix/store/fz12kkkd0x1996760g9m9ypzy57r296b-prl-tools-17.1.1-51537/lib/libEGL.so.1.0.0
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
error: builder for '/nix/store/rhhpmmqcld8df9vk7ik64pa6wa8zri19-prl-tools-17.1.1-51537.drv' failed with exit code 1
```

Adding these lines fixes the build issue for me.

```
      ${if aarch64 then "" else "
      ln -s libGL.so.1.0.0 libGL.so
      ln -s libGL.so.1.0.0 libGL.so.1
      ln -s libPrlDRI.so.1.0.0 libPrlDRI.so.1
      ln -s libEGL.so.1.0.0 libEGL.so.1
      ln -s libgbm.so.1.0.0 libgbm.so.1
      "}
```
