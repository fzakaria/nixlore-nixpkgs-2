From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.phik: fix build
Date: Thu, 19 May 2022 12:40:30 +0000
Message-ID: <172751.rc877005137@nixpkgs.nixlore.dev>
In-Reply-To: <172751.rc876839660@nixpkgs.nixlore.dev>
References: <172751@nixpkgs.nixlore.dev> <172751.rc876839660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172751#discussion_r877005137
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -50,8 +52,11 @@ buildPythonPackage rec {
> [...]
>      ninja
> +    scikit-build
>    ];
>  
> +  pythonImportCheck = [ "phik" ];
> +
>    postInstall = ''
>    rm -r $out/bin

Can do, but this is how it was before me. I try to make PR as small as possible.
