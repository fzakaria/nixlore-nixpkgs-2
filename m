From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimacy: init at 0.6.2
Date: Thu, 26 Jan 2023 00:57:28 +0000
Message-ID: <212255.rc1087335732@nixpkgs.nixlore.dev>
In-Reply-To: <212255.patch.22c85eab53fa@nixpkgs.nixlore.dev>
References: <212255@nixpkgs.nixlore.dev> <212255.patch.22c85eab53fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212255#discussion_r1087335732
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/minimacy/default.nix b/pkgs/development/compilers/minimacy/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  # TODO: build graphic version for darwin
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    pushd ${if stdenv.isDarwin then "macos/cmdline" else "unix"}
> +    ${if stdenv.isDarwin then "make nox" else "make all"} CC=${stdenv.cc.targetPrefix}cc
> +    popd

```
preBuild = ''
  pushd ${if stdenv.isDarwin then "macos/cmdline" else "unix"}
'';

buildFlags = if stdenv.isDarwin [ "nox" ] else [ "all" ] ++ [ "CC=$(CC)" ];

postBuild = ''
  popd
'';
```

That way `enableParallelBuilding` really works.
