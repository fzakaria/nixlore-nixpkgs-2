From: "dansbandit" <dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-djvulibre: init at 0.9.0
Date: Thu, 28 Dec 2023 16:44:24 +0000
Message-ID: <220465.rc1437777017@nixpkgs.nixlore.dev>
In-Reply-To: <220465.rc1437373546@nixpkgs.nixlore.dev>
References: <220465@nixpkgs.nixlore.dev> <220465.rc1437373546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220465#discussion_r1437777017
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-djvulibre/default.nix b/pkgs/development/python-modules/python-djvulibre/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  buildInputs = [
> +    djvulibre
> +    ghostscript
> +    packaging
> +  ];
> +
> +  postFixup = ''
> +    rm -rf djvu

The tests should not be run from the same directory as the Git checkout unless you delete the djvu directory beforehand. https://github.com/FriedrichFroebel/python-djvulibre/issues/8#issuecomment-1656126206
