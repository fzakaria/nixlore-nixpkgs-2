From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.clickgen: 1.1.9 -> 1.2.0, mark as broken on darwin
Date: Wed, 11 May 2022 18:45:21 +0000
Message-ID: <172436.rc870640901@nixpkgs.nixlore.dev>
In-Reply-To: <172436.patch.8878fa39bed6@nixpkgs.nixlore.dev>
References: <172436@nixpkgs.nixlore.dev> <172436.patch.8878fa39bed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172436#discussion_r870640901
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickgen/default.nix b/pkgs/development/python-modules/clickgen/default.nix
> @@ -11,26 +14,36 @@
> [...]
>    propagatedBuildInputs = [ pillow ];
>  
> -  pythonImportsCheck = [ "clickgen" ];
> +  checkInputs = [ pytestCheckHook ];
>  
>    postInstall = ''
> -    install -m644 clickgen/xcursorgen.so $out/${python.sitePackages}/clickgen/xcursorgen.so
> +    # Needs to build xcursorgen.so

Does it make sense to split this up between `postBuild` and `postInstall`? A bit weird to do builds in `postInstall`, IMO.
