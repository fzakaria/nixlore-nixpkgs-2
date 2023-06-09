From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pdm-backend: 2.0.7 -> 2.1.0
Date: Fri, 09 Jun 2023 09:54:09 +0000
Message-ID: <236756.rc1224106408@nixpkgs.nixlore.dev>
In-Reply-To: <236756.rc1223793279@nixpkgs.nixlore.dev>
References: <236756@nixpkgs.nixlore.dev> <236756.rc1223793279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236756#discussion_r1224106408
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdm-backend/default.nix b/pkgs/development/python-modules/pdm-backend/default.nix
> @@ -40,6 +42,10 @@ buildPythonPackage rec {
>      setuptools
>    ];
>  
> +  preCheck = ''
> +    unset PDM_BUILD_SCM_VERSION
> +  '';

I need to set the variable during build, but unset it during tests, so it won't affect the version related tests.
