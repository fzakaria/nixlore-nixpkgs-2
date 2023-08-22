From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: workaround build failure due to missing libgcc
Date: Tue, 22 Aug 2023 11:02:52 +0000
Message-ID: <250710.rc1301474535@nixpkgs.nixlore.dev>
In-Reply-To: <250710.rc1301420410@nixpkgs.nixlore.dev>
References: <250710@nixpkgs.nixlore.dev> <250710.rc1301420410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250710#discussion_r1301474535
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-upstream/default.nix b/pkgs/applications/version-management/radicle-upstream/default.nix
> @@ -25,7 +25,7 @@ let
>      src = contents;
>  
>      nativeBuildInputs = [ autoPatchelfHook ];
> -    buildInputs = [ zlib ];
> +    buildInputs = [ zlib stdenv.cc.cc.libgcc or null ];

> Please add parens for clarity. I'm surprised that even evals.

I took `stdenv.cc.cc.libgcc or null` as is from one of those:

```
$ git grep -F 'stdenv.cc.cc.libgcc or null' | cat
pkgs/development/interpreters/python/pypy/prebuilt.nix:    stdenv.cc.cc.libgcc or null
pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix:    stdenv.cc.cc.libgcc or null
pkgs/development/mobile/androidenv/tools.nix:        stdenv.cc.cc.libgcc or null # fix for https://github.com/NixOS/nixpkgs/issues/226357
pkgs/tools/admin/pulumi-bin/default.nix:  buildInputs = [ stdenv.cc.cc.libgcc or null ];
pkgs/tools/admin/realvnc-vnc-viewer/linux.nix:  buildInputs = [ libX11 libXext stdenv.cc.cc.libgcc or null ];
pkgs/top-level/all-packages.nix:  libgcc = stdenv.cc.cc.libgcc or null;
```

I agree it's confusing, but I though it's at least consistent.

> I think something along the lines of ++ optionals stdenv.cc.isGNU [ stdenv.cc.cc.libgcc ] would be cleaner and easier to read.

I'm not sure if `stdenv.cc.cc.libgcc` is present in `pkgsStatic` (or expected to be present).

>  A comment explaining why it needs this would also be nice. Also why is it cc.cc? Not very knowledgable about stdenv.

Good question. I'm probably the worst person to defend the solution. I filed https://github.com/NixOS/nixpkgs/issues/250744 instead and added a note on the PR that caused the regression: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1687986302
