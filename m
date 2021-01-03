From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pythonix: 0.1.6 -> 0.1.7, fix python module
Date: Sun, 03 Jan 2021 07:20:01 +0000
Message-ID: <108259.rc550967470@nixpkgs.nixlore.dev>
In-Reply-To: <108259.rc550964799@nixpkgs.nixlore.dev>
References: <108259@nixpkgs.nixlore.dev> <108259.rc550964799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108259#discussion_r550967470
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonix/default.nix b/pkgs/development/python-modules/pythonix/default.nix
> @@ -18,6 +18,13 @@ buildPythonPackage rec {
>  
>    buildInputs = [ nix boost ];
>  
> +  postInstall = ''
> +    # XXX why does pythonImportsCheck not set this?
> +    export PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH

Ah, I think I figured it out. The pythonpath is typically set by the pipInstallHook or eggInstallHook. So when we use e.g. a cmake or meson install the pythonpath isn't updated. I like your approach much better, so I just updated the comment
