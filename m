From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indent: fix static build
Date: Sun, 07 Nov 2021 19:30:34 +0000
Message-ID: <144957.rc744304752@nixpkgs.nixlore.dev>
In-Reply-To: <144957.patch.4802e8085d2f@nixpkgs.nixlore.dev>
References: <144957@nixpkgs.nixlore.dev> <144957.patch.4802e8085d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144957#discussion_r744304752
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/indent/default.nix b/pkgs/development/tools/misc/indent/default.nix
> @@ -10,14 +10,17 @@ stdenv.mkDerivation rec {
>    };
>  
>    patches = [ ./darwin.patch ];
> +  makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];
>  
> -  buildInputs = [ texinfo ];
> +  nativeBuildInputs = [ texinfo ];

Now that this works with static compilation (and other types of cross-compilation as well) might be a good idea to set strictDeps to mitigate regressions

```suggestion
  strictDeps = true;
  nativeBuildInputs = [ texinfo ];
```
