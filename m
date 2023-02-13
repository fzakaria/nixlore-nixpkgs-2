From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix darwin ndk symlink
Date: Mon, 13 Feb 2023 09:44:46 +0000
Message-ID: <195752.c1427632480@nixpkgs.nixlore.dev>
In-Reply-To: <195752@nixpkgs.nixlore.dev>
References: <195752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195752#issuecomment-1427632480
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this PR broke another thing as well, which I didn't notice:
https://github.com/NixOS/nixpkgs/blob/42e98b3343325b9af782962e9c9840421b425cfd/pkgs/development/mobile/androidenv/ndk-bundle/default.nix#L40-L44
Why is this running find only on `toolchains/llvm/prebuilt/linux-x86_64`. There are multiple toolchains there, not just LLVM:
```
[nix-shell:/nix/store/084pp923k5k24gnb44h9d6azk84grnh8-androidsdk-mod-sdk/ndk/22.1.7171670]$ ls -l toolchains/
total 3
dr-xr-xr-x 3 root root 3 Jan  1  1970 aarch64-linux-android-4.9
dr-xr-xr-x 3 root root 3 Jan  1  1970 arm-linux-androideabi-4.9
dr-xr-xr-x 3 root root 3 Jan  1  1970 llvm
dr-xr-xr-x 3 root root 3 Jan  1  1970 renderscript
dr-xr-xr-x 3 root root 3 Jan  1  1970 x86-4.9
dr-xr-xr-x 3 root root 3 Jan  1  1970 x86_64-4.9
```
Why was this changed from this?
https://github.com/NixOS/nixpkgs/blob/1c6eb4876f71e8903ae9f73e6adf45fdbebc0292/pkgs/development/mobile/androidenv/ndk-bundle/default.nix#L40-L42
Because now prebuilt toolshains for anything else other than LLVM are broken as well:
```
 > toolchains/x86_64-4.9/prebuilt/linux-x86_64/bin/x86_64-linux-android-strip
bash: toolchains/x86_64-4.9/prebuilt/linux-x86_64/bin/x86_64-linux-android-strip: No such file or directory
```
Why was that change made? @sheldonneuberger-sc
