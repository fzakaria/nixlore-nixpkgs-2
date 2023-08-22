From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: workaround build failure due to missing libgcc
Date: Tue, 22 Aug 2023 11:21:48 +0000
Message-ID: <250710.rc1301494285@nixpkgs.nixlore.dev>
In-Reply-To: <250710.rc1301420410@nixpkgs.nixlore.dev>
References: <250710@nixpkgs.nixlore.dev> <250710.rc1301420410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250710#discussion_r1301494285
X-GitHub-Login: vcunat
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

https://github.com/NixOS/nix/issues/629
