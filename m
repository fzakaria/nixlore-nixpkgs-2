From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update gitAndTools.gita and add bash completion
Date: Sun, 31 May 2020 22:03:58 +0000
Message-ID: <89085.rc432988902@nixpkgs.nixlore.dev>
In-Reply-To: <89085.patch.a34547730f65@nixpkgs.nixlore.dev>
References: <89085@nixpkgs.nixlore.dev> <89085.patch.a34547730f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89085#discussion_r432988902
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gita/default.nix b/pkgs/applications/version-management/git-and-tools/gita/default.nix
> @@ -1,24 +1,38 @@
> [...]
>      setuptools
>    ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    installShellCompletion --bash --name gita ${
> +      fetchurl {

looks like the completions are part of the repository, but aren't in the pypi tarball. 
Would you mind replacing `fetchPypi` with `fetchFromGitHub`? and install the completions from there
