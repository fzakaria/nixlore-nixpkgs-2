From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdtoolkit: init at 3.3.1
Date: Wed, 16 Feb 2022 01:38:53 +0000
Message-ID: <160040.rc807461576@nixpkgs.nixlore.dev>
In-Reply-To: <160040.patch.e94f50a04463@nixpkgs.nixlore.dev>
References: <160040@nixpkgs.nixlore.dev> <160040.patch.e94f50a04463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160040#discussion_r807461576
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdtoolkit/default.nix b/pkgs/development/python-modules/gdtoolkit/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  disabled = pythonOlder "3.7";
> +
> +  # Tests cannot be run because they need network to install additional dependencies using pip and tox
> +  doCheck = false;
> +  pythonImportsCheck = [ "gdtoolkit" "gdtoolkit.formatter" "gdtoolkit.linter" "gdtoolkit.parser" ];
> +
> +  meta = {

It looks like `meta.maintainers` is missing, which is required for new packages
