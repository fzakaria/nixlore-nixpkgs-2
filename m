From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.paperwork-backend: Fix tests
Date: Thu, 25 Aug 2022 16:10:53 +0000
Message-ID: <187707.rc955168791@nixpkgs.nixlore.dev>
In-Reply-To: <187707.patch.22ad69876076@nixpkgs.nixlore.dev>
References: <187707@nixpkgs.nixlore.dev> <187707.patch.22ad69876076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187707#discussion_r955168791
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperwork/paperwork-backend.nix b/pkgs/applications/office/paperwork/paperwork-backend.nix
> @@ -30,48 +31,56 @@ buildPythonPackage rec {
> [...]
>    preBuild = ''
>      make l10n_compile
>    '';
>  
> -  checkInputs = [ openpaperwork-gtk psutil pkgs.libreoffice ];
> +  checkPhase = ''
> +    export HOME=$(mktemp -d)
> +    ${python.interpreter} -m unittest

please use unittestCheckHook instead. (it's a recent addition, you need to rebase your PR)
