From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] man-db: add support for zstd + fix undeclared runtime deps
Date: Fri, 30 Apr 2021 12:52:43 +0000
Message-ID: <121147.rc623853397@nixpkgs.nixlore.dev>
In-Reply-To: <121147.patch.50794b3d86a7@nixpkgs.nixlore.dev>
References: <121147@nixpkgs.nixlore.dev> <121147.patch.50794b3d86a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121147#discussion_r623853397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
> @@ -1,17 +1,32 @@
> [...]
>      sha256 = "sha256-tmyZ7frRatkoyIn4fPdjgCY8FgkyPCgLOp5pY/2xZ1Y=";
>    };
>  
>    outputs = [ "out" "doc" ];
>    outputMan = "out"; # users will want `man man` to work
>  
> -  nativeBuildInputs = [ pkg-config makeWrapper groff ];
> +  nativeBuildInputs = [ autoreconfHook gettext groff libtool makeWrapper pkg-config zstd ];

```suggestion
  nativeBuildInputs = [ autoreconfHook groff makeWrapper pkg-config zstd ];
```

they are already included in the hook.
