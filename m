From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 24 Apr 2021 22:42:02 +0000
Message-ID: <119719.rc619718850@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.22ecb14d70e3@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.22ecb14d70e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619718850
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

Instead of a wrapper shell script, it is also possible to patch the python script directly, see https://git.orlives.de/schmittlauch/nixos-seafile-overlay/src/branch/mainline/seafile-server/default.nix#L106

In the end, that might be a matter of taste though.
