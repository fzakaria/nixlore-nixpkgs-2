From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Sun, 24 Jan 2021 12:45:00 +0000
Message-ID: <109477.c766342200@nixpkgs.nixlore.dev>
In-Reply-To: <109477@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#issuecomment-766342200
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @PeterZainzinger Fixed the issue. Now Flutter 1.22.5 builds and runs (at least on my machine).
> 
> I would like to try. Not sure if the outputHash in deps.nix is stable. Looks like a bit of an hack to be tbh and something that has to be maintained in the future. But if it works....

It should be. I took this trick from the official docs: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/maven.section.md#double-invocation. Yeah, it is for Maven but applied you can apply the idea in other places.

BTW, it is generated from a `pubspec.lock` that is included in `flutter_tools` directory. I can't see a reason why this would change (unless Dart is doing something bizarre here).
