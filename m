From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 25 Apr 2021 16:28:28 +0000
Message-ID: <119719.rc619841320@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619718850@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619718850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619841320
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

I don't see how to use `patchPythonScript` to bring `$out/thirdparts` into python path. Any idea?
