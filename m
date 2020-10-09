From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Fri, 09 Oct 2020 17:33:16 +0000
Message-ID: <100085.rc502577293@nixpkgs.nixlore.dev>
In-Reply-To: <100085.patch.4600ea9c31f9@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev> <100085.patch.4600ea9c31f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#discussion_r502577293
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/miranda/default.nix b/pkgs/development/compilers/miranda/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/lib
> +    mkdir -p $out/share/man/man1
> +    cp mira $out/bin
> +    cp mira.1 $out/share/man/man1
> +    cp -pPR miralib $out/lib
> +  '';
> +
> +  buildInputs = [ gcc ];

`gcc` is always there. As for your unfound libraries, try: `dontStrip = true;`.
