From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Decent Sampler
Date: Thu, 07 Dec 2023 10:31:16 +0000
Message-ID: <238499.c1845088518@nixpkgs.nixlore.dev>
In-Reply-To: <238499@nixpkgs.nixlore.dev>
References: <238499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238499#issuecomment-1845088518
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some good news. I managed to get Decent Sampler working on NixOS via `pkgs.buildFHSEnv`.
Since this is the first time I am using this build method I am not sure how this is working, but I am posting the details here now to keep a good log of what is happening. I also am not sure how to package this for nixpkgs.

Here I am able to run DecentSampler binary without it being patched (manually or via autoPatchelfHook).
So here you just download DecentSampler as a normal Linux download then point this `shell.nix` file's `runScript` attribute at the Decent Sampler binary (`./nixpkgs/source/DecentSampler`) and `it just works`™.

I simply copied the example from https://ryantm.github.io/nixpkgs/builders/special/fhs-environments/ and added `freetype` and `nghttp2`.

I have tried removing ` ++ (with pkgs.xorg; [ libX11 libXcursor libXrandr ])` but it goes back to segfaulting.
So this might be the reason?
```nix
# file: shell.nix
# use nix-shell to run
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSEnv {
  name = "simple-x11-env";
  targetPkgs = pkgs: (with pkgs; [
    udev
    alsa-lib 
    freetype 
    nghttp2
  ]) ++ (with pkgs.xorg; [
    libX11
    libXcursor
    libXrandr
  ]);
  multiPkgs = pkgs: (with pkgs; [
    udev
    alsa-lib
  ]);
  runScript = "./nixpkgs/source/DecentSampler";
}).env
```
Can anyone explain why this works when the other methods end with a `segfault`?
