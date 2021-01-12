From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Tue, 12 Jan 2021 10:44:56 +0000
Message-ID: <104920.rc555677044@nixpkgs.nixlore.dev>
In-Reply-To: <104920.rc554562204@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev> <104920.rc554562204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#discussion_r555677044
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
> @@ -1,24 +1,26 @@
>  { stdenv, fetchurl, cmake, pkgconfig, glib, libX11, libXext, libXinerama, libXrandr
> -, withDoc ? stdenv.buildPlatform == stdenv.targetPlatform, asciidoc ? null }:
> +, python3, xdotool, xorg, xterm, runtimeShell
> +, withDoc ? stdenv.buildPlatform == stdenv.targetPlatform, asciidoc ? null

I think you missed my point: this is about the `callPackage` mechanism. *Not the evaluation nor the realisation*. Consider this:
```
> callPackage ({ doesNotExist, hello }: hello) {}
error: anonymous function at (string):1:14 called without required argument 'doesNotExist'
```
You'll get this error while `doesNotExist` *is* a false dependency. So things *happens*.

I will not answer all of your comments (but I can if you want) because I think we are both wasting time since we did not discussed the same thing. You try to demonstrate something which is not about what I talked about. (Some sentences show that you clearly did not understand what I mean – I apologize if I was not clear enough. Your diff removes the assertion that asciidoc is not null, set it to null and you say that the tests fail. Obviously. But what are you trying to prove?)

That being said, I'm willing to do the change (as I said "unless this has changed recently?") if this is the current pattern in nixpkgs (even though I think that's not a good thing and is a loss of information). Could you just direct me to a discussion/PR/issue/comment/RFC stating that? Thanks.
