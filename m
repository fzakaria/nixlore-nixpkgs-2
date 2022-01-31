From: "pachiras" <pachiras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildFHSUserEnv` doesn't works with nix-shell shebang `-i` pattern
Date: Mon, 31 Jan 2022 06:13:48 +0000
Message-ID: <153693.c1025412979@nixpkgs.nixlore.dev>
In-Reply-To: <153693@nixpkgs.nixlore.dev>
References: <153693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153693#issuecomment-1025412979
X-GitHub-Login: pachiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in the same situation.

Here is my `deps.nix`.
```
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
         name = "bazel_env";
         targetPkgs = pkgs: (with pkgs; [
                         bazel
                         glibc
                         gcc
                         git
         ]);

 }).env
```
And the `build.sh` is:
```
#! /usr/bin/env nix-shell
#! nix-shell deps.nix -i bash --pure

bazel --help
```
Executing `build.sh` gets me into the `nix-shell`, but shows nothing.
No error messages.

I would be appreciated if someone gave me a hint.
