From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.omegaconf: 1.4.1 -> 2.1.0
Date: Thu, 19 Aug 2021 17:29:18 +0000
Message-ID: <134745.rc692342741@nixpkgs.nixlore.dev>
In-Reply-To: <134745.patch.6ae24c90f0b9@nixpkgs.nixlore.dev>
References: <134745@nixpkgs.nixlore.dev> <134745.patch.6ae24c90f0b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134745#discussion_r692342741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
> @@ -1,20 +1,24 @@
> [...]
> +    sha256 = "sha256-0aDlqPXELxQ/lnw4Hd9es8ldYhUP/TacH9AIyaffwnI=";
>    };
>  
> -  checkInputs = [ pytest ];
> -  buildInputs = [ pytest-runner ];
> -  propagatedBuildInputs = [ pyyaml six ] ++ lib.optional isPy27 pathlib2;
> +  checkInputs = [ pytestCheckHook pytest-mock ];
> +  nativeBuildInputs = [ jre_minimal pytest-runner ];

Please patch out the requirement for pytest-runner. it is useless in nixpkgs.
