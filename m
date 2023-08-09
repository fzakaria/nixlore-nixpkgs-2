From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinocchio: 2.6.19 -> 2.6.20
Date: Wed, 09 Aug 2023 21:20:46 +0000
Message-ID: <248118.rc1289210980@nixpkgs.nixlore.dev>
In-Reply-To: <248118.patch.94924be1418c@nixpkgs.nixlore.dev>
References: <248118@nixpkgs.nixlore.dev> <248118.patch.94924be1418c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248118#discussion_r1289210980
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/example-robot-data/default.nix b/pkgs/development/libraries/example-robot-data/default.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    doCheck = true;
> +  preCheck = "ln -s /build/source /build/${finalAttrs.pname}";

This line fails on darwin:

```bash
running tests
ln: failed to create symbolic link '/build/example-robot-data': No such file or directory
```

Is there a way to avoid referencing the absolute path?
