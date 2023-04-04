From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testpath: fix build reproducibility
Date: Tue, 04 Apr 2023 20:52:38 +0000
Message-ID: <223776.rc1157751395@nixpkgs.nixlore.dev>
In-Reply-To: <223776.rc1157451066@nixpkgs.nixlore.dev>
References: <223776@nixpkgs.nixlore.dev> <223776.rc1157451066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223776#discussion_r1157751395
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testpath/default.nix b/pkgs/development/python-modules/testpath/default.nix
> @@ -24,6 +24,12 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  # exe are only required when testpath is used on windows
> +  # https://github.com/jupyter/testpath/blob/de8ca59539eb23b9781e55848b7d2646c8c61df9/testpath/commands.py#L128
> +  preBuild = lib.optional (!stdenv.targetPlatform.isWindows) ''

oops! Thank you! https://github.com/NixOS/nixpkgs/pull/224705
