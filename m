From: "dyaso" <dyaso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Tue, 03 May 2022 18:02:41 +0000
Message-ID: <124963.c1116390897@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-1116390897
X-GitHub-Login: dyaso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm most interested in using the level and animation editors, and the in-editor python scripting (which doesn't run in the game engine, just automates tasks within the Editor itself). I don't need to build and package games separately, so long as the Play In Editor feature works (the play button on the top central toolbar). If you have the content examples working, that is everything I was hoping for.

Unfortunately, now I'm getting an error about not being able to download `UnrealEngine-5.0.1-release.zip` automatically, despite just downloading and adding it to the store as advised.

Tail of the installation output
```
$ nix-store --add-fixed sha256 downloads/UnrealEngine-5.0.1-release.zip 
/nix/store/asnk5fc2wv6br0qcasa0rbm6vf3biy0x-UnrealEngine-5.0.1-release.zip
```
Btw i'm trying to install the whole thing with `$ nix-env -f ue5nix/ -iA 'ue5'` , hope that's correct.
```
/nix/store/zz7k2dvk4dacixsgz899v4gsd93rdi0s-4b04e4b958292f22dda67f4b10168f4465a1e5da.drv
  /nix/store/zz9n51hqiysywrwmnvnl4ybjgki5mip5-f7a44be87cd8b2cc22a5c6580998902cd597ffac.drv
  /nix/store/xsah6clnmk6qkhgq4mgndbv9amrvhj9s-link-deps.sh.drv
  /nix/store/djqgp32g9nppwdlw1c65vq9qm8w9akas-ue5-unwrapped-5.0.1.drv
  /nix/store/7p3hypzpy1263fqwk3wp9sm8lldb8r4d-run-ue5.drv
  /nix/store/9l5jyhh2l365741h5m9q1gcf44vzvrzx-NVIDIA-Linux-x86_64-510.39.01.run.drv
  /nix/store/q2jw4zpp4zqxm6s65fpgs587vvkhpb07-nvidia-x11-510.39.01-5.15.34.drv
  /nix/store/b5szdf0zsrv6p2jsdxfhs95rfg8lhn47-UnrealEditor-usr-multi.drv
  /nix/store/dpnbwavz2a0gxr144lzwqxi0sy868fj3-UnrealEditor-init.drv
  /nix/store/gqfz9vfrcydhiaa393w6945bl27w5jmj-UnrealEditor-usr-target.drv
  /nix/store/m6v27rp04nwf2rnc5m94b2r4y27knf40-UnrealEditor-fhs.drv
  /nix/store/lzrsh8kg3pi79zzh31r73q660c2yk28y-UnrealEditor.drv
  /nix/store/bcn9i9rf31y36ynwlnmvnxsj72vcjr6d-UnrealEditor.drv
building '/nix/store/lpa799dhcbj11gbgr7gjpp6ywwcsr2hr-UnrealEngine-5.0.1-release.zip.drv'...
building '/nix/store/rdic62lf2fb07afhfp68gxpby06j51r5-06ff1948527143f9d1793ee543d2dcfb747a855f.drv'...
building '/nix/store/bf14nnfk7n7mhpwglj1bbxl7gpvz02f1-070808461825eec7222431e9b3ea81fb7e43b80e.drv'...
building '/nix/store/6z36i4cgqg6rk3nkiy34jyhs8rpbx07s-089f18ba43366ca33d2d15e83d1858473d9c2d61.drv'...

***
Unfortunately, we cannot download file UnrealEngine-5.0.1-release.zip automatically.
Please go to https://github.com/EpicGames/UnrealEngine/releases/tag/5.0.1-release to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 UnrealEngine-5.0.1-release.zip
or
  nix-prefetch-url --type sha256 file:///path/to/UnrealEngine-5.0.1-release.zip

***

error: builder for '/nix/store/lpa799dhcbj11gbgr7gjpp6ywwcsr2hr-UnrealEngine-5.0.1-release.zip.drv' failed with exit code 1;
       last 10 log lines:
       > ***
       > Unfortunately, we cannot download file UnrealEngine-5.0.1-release.zip automatically.
       > Please go to https://github.com/EpicGames/UnrealEngine/releases/tag/5.0.1-release to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 UnrealEngine-5.0.1-release.zip
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/UnrealEngine-5.0.1-release.zip
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/lpa799dhcbj11gbgr7gjpp6ywwcsr2hr-UnrealEngine-5.0.1-release.zip.drv'.
error: 1 dependencies of derivation '/nix/store/djqgp32g9nppwdlw1c65vq9qm8w9akas-ue5-unwrapped-5.0.1.drv' failed to build
building '/nix/store/9l5jyhh2l365741h5m9q1gcf44vzvrzx-NVIDIA-Linux-x86_64-510.39.01.run.drv'...
error: 1 dependencies of derivation '/nix/store/7p3hypzpy1263fqwk3wp9sm8lldb8r4d-run-ue5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dpnbwavz2a0gxr144lzwqxi0sy868fj3-UnrealEditor-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lzrsh8kg3pi79zzh31r73q660c2yk28y-UnrealEditor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bcn9i9rf31y36ynwlnmvnxsj72vcjr6d-UnrealEditor.drv' failed to build
```
