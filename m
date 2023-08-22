From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Tue, 22 Aug 2023 07:38:18 +0000
Message-ID: <250398.rc1301160263@nixpkgs.nixlore.dev>
In-Reply-To: <250398.patch.b1c95fb84337@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev> <250398.patch.b1c95fb84337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#discussion_r1301160263
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
> @@ -36,14 +43,48 @@ buildPythonPackage rec {
> [...]
> +  ];
> +
> +  outputs = [
> +    "out"
> +    "man"
>    ];
>  
> +  postBuild = ''

Perhaps I'd comment here that using `sphinxHook` is not easier then running these commands yourself, due to pip putting docs in non expected locations.
