From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.distlib: remove unnecessary and unreproducible exe's
Date: Tue, 04 Apr 2023 16:44:57 +0000
Message-ID: <224670.rc1157515134@nixpkgs.nixlore.dev>
In-Reply-To: <224670.rc1157511551@nixpkgs.nixlore.dev>
References: <224670@nixpkgs.nixlore.dev> <224670.rc1157511551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224670#discussion_r1157515134
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distlib/default.nix b/pkgs/development/python-modules/distlib/default.nix
> @@ -18,6 +19,10 @@ buildPythonPackage rec {
>      setuptools
>    ];
>  
> +  postInstall = lib.optionalString (!stdenv.targetPlatform.isWindows) ''

```suggestion
  preFixup = lib.optionalString (!stdenv.targetPlatform.isWindows) ''
```
