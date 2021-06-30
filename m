From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlang: use shipped Makefile instead of custom buildPhase
Date: Wed, 30 Jun 2021 01:33:07 +0000
Message-ID: <128527.rc661067899@nixpkgs.nixlore.dev>
In-Reply-To: <128527.patch.f713f6cb0572@nixpkgs.nixlore.dev>
References: <128527@nixpkgs.nixlore.dev> <128527.patch.f713f6cb0572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128527#discussion_r661067899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -43,6 +42,7 @@ stdenv.mkDerivation rec {
>      cp -r {cmd,vlib,thirdparty} $out/lib
>      mv v $out/lib
>      ln -s $out/lib/v $out/bin/v
> +    wrapProgram $out/bin/v --prefix PATH : ${stdenv.cc}/bin

```suggestion
    wrapProgram $out/bin/v --prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}
```
