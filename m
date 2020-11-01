From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor rabbitvcs
Date: Sun, 01 Nov 2020 19:32:58 +0000
Message-ID: <102378.rc515662073@nixpkgs.nixlore.dev>
In-Reply-To: <102378.patch.3e7d79181309@nixpkgs.nixlore.dev>
References: <102378@nixpkgs.nixlore.dev> <102378.patch.3e7d79181309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102378#discussion_r515662073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
> @@ -8,52 +9,70 @@
> [...]
> -  checkPhase = "make -C ../Tests";
> +  checkInputs = [ pkgs.glibcLocales  ];
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # It is not only shebangs, some tests also write scripts dynamically
> +    # so it is easier to simply search and replace
> +    sed -i "s|/bin/bash|${pkgs.bash}/bin/bash|" ../Tests/test-*.sh

We can't use patchShebangs here?
