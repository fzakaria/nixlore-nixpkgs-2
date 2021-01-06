From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pythonix: 0.1.6 -> 0.1.7, fix python module
Date: Wed, 06 Jan 2021 10:19:03 +0000
Message-ID: <108259.rc552488304@nixpkgs.nixlore.dev>
In-Reply-To: <108259.rc550964799@nixpkgs.nixlore.dev>
References: <108259@nixpkgs.nixlore.dev> <108259.rc550964799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108259#discussion_r552488304
X-GitHub-Login: Mic92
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

I need to wait for upstream to fix this bug so: https://gitlab.com/thiblahute/mesonpep517/-/issues/5
