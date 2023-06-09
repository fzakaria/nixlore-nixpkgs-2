From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pdm-backend: 2.0.7 -> 2.1.0
Date: Fri, 09 Jun 2023 13:39:33 +0000
Message-ID: <236756.rc1224324741@nixpkgs.nixlore.dev>
In-Reply-To: <236756.rc1223793279@nixpkgs.nixlore.dev>
References: <236756@nixpkgs.nixlore.dev> <236756.rc1223793279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236756#discussion_r1224324741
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

TBH it's not their fault we are carrying this environment variable throughout the whole build instead of passing it only to the build process.
