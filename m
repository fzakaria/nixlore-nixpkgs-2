From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fix darwin build of unar
Date: Wed, 04 Jan 2023 12:09:31 +0000
Message-ID: <145368.c1370850397@nixpkgs.nixlore.dev>
In-Reply-To: <145368@nixpkgs.nixlore.dev>
References: <145368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145368#issuecomment-1370850397
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If someone wants to know what is the link error I am getting, here is the build log: http://ix.io/3EBa
> 
> The error:
> 
> ```
> ld: file not found: /nix/store/q52ki50zqgjp75r4ng4q50aqbpdzc3ra-clang-7.1.0/lib/arc/libarclite_macosx.a
> ```
> 
> As far I understand from searching, `libarclite_macosx.a` is proprietary so we can't link to it directly. Still, I am really curious on why it is trying to build with ARC enabled since I am not passing `-fobjc-arc` as parameter to `xcodebuild`.

Maybe we should use Text API files, similar to what we do when linking against `Cocoa.Framework`?
