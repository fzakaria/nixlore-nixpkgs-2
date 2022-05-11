From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Wed, 11 May 2022 15:07:24 +0000
Message-ID: <110336.rc870436262@nixpkgs.nixlore.dev>
In-Reply-To: <110336@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r870436262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/remctl/default.nix b/pkgs/tools/networking/remctl/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  checkTarget = "check-local";
> +
> +  # Copy automake-customized perl & python source to their own outputs
> +  # for later consumption by the perl & python packages.
> +  postInstall = ''
> +    cp -R perl $perlsrc
> +    cp -R tests/tap/perl/Test $perlsrc/t/lib
> +    cp -R python $pythonsrc

I don't think we need this at all. We can just use the python directory from source straight.
