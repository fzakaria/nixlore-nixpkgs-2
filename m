From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 29 Apr 2021 23:34:42 +0000
Message-ID: <119719.rc623491377@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619718850@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619718850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r623491377
X-GitHub-Login: schmittlauch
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

Disclaimer: I never got into a state where I could test the setup in practice.
But: Is there even a need for a `thirdparts` directory? That is just Seafile's way of vendoring certain libraries, which are all available directly from PyPi as well. So my approach was to package all of these python modules as normal python modules, and use `patchPythonScript` to make them being found at import time. No need to construct a separate `thirdparts` vendoring dir.
