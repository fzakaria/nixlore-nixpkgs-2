From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 07 Sep 2022 07:00:41 +0000
Message-ID: <184511.rc964457454@nixpkgs.nixlore.dev>
In-Reply-To: <184511.rc962338374@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.rc962338374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r964457454
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +
> +    # Replace the functionality that setuptools-scm provides by adding the version to a file.
> +    echo 'version = "${version}"' > playwright/_repo_version.py
> +  '';
> +
> +  preBuild = ''
> +    mkdir -p driver
> +    cp ${driver.src} ./driver/${driver.filename}

On second though, we can skip that entirely. It's only to fool setup.py anyway, so it's probably smarter to just patch the setup script so that it won't try and extract the driver
