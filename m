From: "PeterZainzinger" <PeterZainzinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Sun, 24 Jan 2021 08:31:43 +0000
Message-ID: <109477.c766311112@nixpkgs.nixlore.dev>
In-Reply-To: <109477@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#issuecomment-766311112
X-GitHub-Login: PeterZainzinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Didn't bump Flutter to version 1.22.5 because it is missing some dependency. I think it is lack of a proper Dart release with this version of Flutter (Google didn't release Dart 2.10.5), so it tries to download the dependency from https://pub.dev/ and fails because we use --offline flag during build.

@thiagokokada  I tried your your diff and it works with `1.22.4` but not with `1.22.5` even after bumping dart to `2.10.5` (which is release as by now) with same described error:

 ```
configuring
  no configure script, doing nothing
  building
  Resolving dependencies...
  Because flutter_tools depends on node_preamble any which doesn't exist (could not find package node_preamble in cache), version solving failed.
```

The same issue occurs when trying to use a beta/dev/master version using `mkFlutter`. So I don't think this could be merged as is cause it prevents to use any other version than `1.22.4`
