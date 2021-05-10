From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] chia: init at 1.1.5
Date: Mon, 10 May 2021 23:24:51 +0000
Message-ID: <122324.rc629744449@nixpkgs.nixlore.dev>
In-Reply-To: <122324.patch.e6017047ac23@nixpkgs.nixlore.dev>
References: <122324@nixpkgs.nixlore.dev> <122324.patch.e6017047ac23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122324#discussion_r629744449
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeBuildInputs = with python3Packages; [
> +    setuptools_scm
> +  ];
> +
> +  # give a hint to setuptools_scm on package version
> +  preBuild = ''
> +    export SETUPTOOLS_SCM_PRETEND_VERSION="v${version}"
> +  '';

I think this looks cleaner
```suggestion
  SETUPTOOLS_SCM_PRETEND_VERSION = "v${version}";
```
