From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outputcheck: init at 0.4.2
Date: Mon, 18 Sep 2023 02:53:49 +0000
Message-ID: <255738.rc1328209117@nixpkgs.nixlore.dev>
In-Reply-To: <255738.r1630219876@nixpkgs.nixlore.dev>
References: <255738@nixpkgs.nixlore.dev> <255738.r1630219876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255738#discussion_r1328209117
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outputcheck/default.nix b/pkgs/development/python-modules/outputcheck/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "stp";
> +    repo = "OutputCheck";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-QAlX+dmDKawnEzxtn9TToEmsA9jjzwO04l4bLM3fR/g=";
> +  };
> +
> +  # Fix version number cannot find error
> +  prePatch = ''

prePatch is really only used for operations that need to be done before the patch phase, such as dos2unix, which converts the file format.

Can we move this command to postPatch or preBuild?
