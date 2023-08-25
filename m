From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Fix some more issues on staging-next related to Python bootstrap changes
Date: Fri, 25 Aug 2023 00:12:25 +0000
Message-ID: <251240.rc1304988452@nixpkgs.nixlore.dev>
In-Reply-To: <251240.patch.29d7fe9fc5f9@nixpkgs.nixlore.dev>
References: <251240@nixpkgs.nixlore.dev> <251240.patch.29d7fe9fc5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251240#discussion_r1304988452
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
> @@ -30,6 +32,10 @@ buildPythonPackage rec {
>      ./skip-tests.patch
>    ];
>  
> +  nativeBuildInputs = [
> +    poetry-core

Given that we don't use poetry during the build, it seems silly to depend on it.
