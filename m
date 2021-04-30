From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Fri, 30 Apr 2021 06:28:00 +0000
Message-ID: <119719.rc623640587@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619718850@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619718850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r623640587
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seahub/default.nix b/pkgs/development/python-modules/seahub/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    qrcode
> +    pysearpc
> +    seaserv
> +  ];
> +
> +  installPhase = ''
> +    cp -dr --no-preserve='ownership' . $out/
> +    wrapProgram $out/manage.py \

This is not just vendoring, they rely on modified versions of the packages. See for instance this [PR](https://github.com/haiwen/seahub/pull/4191). Since there is no description, we don't known what they changed :shrug:
