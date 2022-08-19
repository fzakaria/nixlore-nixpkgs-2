From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terra: 1.0.4 -> 1.0.5
Date: Fri, 19 Aug 2022 17:19:43 +0000
Message-ID: <187065.rc950414997@nixpkgs.nixlore.dev>
In-Reply-To: <187065.patch.e1a705d11131@nixpkgs.nixlore.dev>
References: <187065@nixpkgs.nixlore.dev> <187065.patch.e1a705d11131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187065#discussion_r950414997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -2,14 +2,14 @@
>  , symlinkJoin, breakpointHook, cudaPackages, enableCUDA ? false }:

```suggestion
, symlinkJoin, breakpointHook, cudaPackages, enableCUDA ? false
, libobjc
}:
```
and please add 

```nix
buildInputs = lib.optionals. stdenv.isDarwin [ libobjc ];
```
