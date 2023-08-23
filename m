From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: workaround build failure due to missing libgcc
Date: Wed, 23 Aug 2023 04:47:05 +0000
Message-ID: <250710.rc1302476924@nixpkgs.nixlore.dev>
In-Reply-To: <250710.rc1301420410@nixpkgs.nixlore.dev>
References: <250710@nixpkgs.nixlore.dev> <250710.rc1301420410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250710#discussion_r1302476924
X-GitHub-Login: ghost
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

> I'm not sure if `stdenv.cc.cc.libgcc` is present in `pkgsStatic` (or expected to be present).

It isn't.  `pkgsStatic` is [one the common reasons for the `or null`](https://github.com/NixOS/nixpkgs/pull/232000#issuecomment-1633106765).

`dlopen()` has always been an unsolved problem for `autoPatchelfHook`.
