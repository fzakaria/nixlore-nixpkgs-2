From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicorn: 2.0.0-rc7 -> 2.0.1
Date: Thu, 03 Nov 2022 22:49:22 +0000
Message-ID: <199191.r1167755288@nixpkgs.nixlore.dev>
In-Reply-To: <199191@nixpkgs.nixlore.dev>
References: <199191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199191#pullrequestreview-1167755288
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it fails on darwin

```
> CMake Error at bundle_static.cmake:47 (find_program):
>   Could not find lib_tool using the following names: libtool
```

I'm guessing we need to add `darwin.cctools` to the `nativeBuildInputs` when building for darwin.
