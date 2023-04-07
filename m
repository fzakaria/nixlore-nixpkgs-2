From: "chaoky" <chaoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] activitywatch: init at 0.12.1
Date: Fri, 07 Apr 2023 16:06:22 +0000
Message-ID: <214085.c1500421716@nixpkgs.nixlore.dev>
In-Reply-To: <214085@nixpkgs.nixlore.dev>
References: <214085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214085#issuecomment-1500421716
X-GitHub-Login: chaoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @chaoky this recipe doesn't seem to work for me. None of the bundled binaries have been patched. They all still expect `/lib64/ld-linux-x86-64.so.2` to be the interpreter.
> 
> ```
> % file /nix/store/9cvi0pxc2dibqjsmryd5baz279888gc4-ActivityWatch-0.12.1/opt/activitywatch/aw-qt 
> /nix/store/9cvi0pxc2dibqjsmryd5baz279888gc4-ActivityWatch-0.12.1/opt/activitywatch/aw-qt: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, BuildID[sha1]=9230f3fa19123436d7e9b46b02c11f1e492895c1, for GNU/Linux 2.6.32, stripped
> 
> % ./.nix-profile/bin/aw-qt 
> zsh: no such file or directory: ./.nix-profile/bin/aw-qt
> ```
> 
> Did you do something else to have this recipe running in your system?

It's wrapped now, the autoPatchelfHook is only there to pick up libz.so.1, I couldn't figure out how to include this library otherwise
