From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 02 Jul 2020 15:05:17 +0000
Message-ID: <91342.rc449068395@nixpkgs.nixlore.dev>
In-Reply-To: <91342.rc448951529@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev> <91342.rc448951529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#discussion_r449068395
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  buildPhase = ''
> +    maturin build --release --manylinux off
> +  '';
> +
> +  installPhase = ''
> +    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
> +    ${python.pythonForBuild.pkgs.bootstrapped-pip}/bin/pip install \

I now changed this to be as close to `pipInstallHook` as possible (though we cannot use `pipInstallHook` itself, since the path of the compiled wheels is different).
