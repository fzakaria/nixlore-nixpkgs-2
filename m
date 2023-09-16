From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: Fix cross compilation and allow disable of SDL
Date: Sat, 16 Sep 2023 23:27:03 +0000
Message-ID: <253638.rc1328020244@nixpkgs.nixlore.dev>
In-Reply-To: <253638.patch.48926aa490da@nixpkgs.nixlore.dev>
References: <253638@nixpkgs.nixlore.dev> <253638.patch.48926aa490da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253638#discussion_r1328020244
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jimtcl/default.nix b/pkgs/development/interpreters/jimtcl/default.nix
> @@ -27,15 +30,16 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      pkg-config
>      asciidoc
> -  ];
> +  ] ++ (lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) buildPackages.jimtcl);

```suggestion
  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ 
    jimtcl
  ];
```

Splicing already gets us the buildPackages version, remember to remove the argument

Is the package needed on all cross or only when build can't execute host

The parentheses around optional/s blocks are unnecessary
