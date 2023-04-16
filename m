From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Sun, 16 Apr 2023 06:52:29 +0000
Message-ID: <201027.c1510123739@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1510123739
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other way to go about doing this, which is a lot simpler, is to use passthru attributes to configure the build environment. E.g.

```
{ prepareDartPackage, fribidi, cairo }:
src:

prepareDartPackage {
  inherit src;
  passthru.includeDirectories = [
    (fribidi + /include/fribidi)
    (cairo.dev + /include)
  ];
}
```

This is less flexible, though.
