From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyb: init at 1.62
Date: Sat, 06 Aug 2022 00:24:40 +0000
Message-ID: <173077.rc939455662@nixpkgs.nixlore.dev>
In-Reply-To: <173077.patch.c9cb8e3b0c01@nixpkgs.nixlore.dev>
References: <173077@nixpkgs.nixlore.dev> <173077.patch.c9cb8e3b0c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173077#discussion_r939455662
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gyb/default.nix b/pkgs/tools/backup/gyb/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,${python3.sitePackages}}
> +    mv gyb.py "$out/bin/gyb"
> +    mv *.py "$out/${python3.sitePackages}/"

This one is kinda wonky, but since its `buildPythonApplication` and not `buildPythonModule` it could be fine in my opinion. I would however like a second opinion though.
