From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.b2sdk: 1.6.0 -> 1.7.0
Date: Sat, 08 May 2021 03:08:15 +0000
Message-ID: <122138.rc628689642@nixpkgs.nixlore.dev>
In-Reply-To: <122138.patch.21e0036ad3fa@nixpkgs.nixlore.dev>
References: <122138@nixpkgs.nixlore.dev> <122138.patch.21e0036ad3fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122138#discussion_r628689642
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -20,6 +20,10 @@ python3Packages.buildPythonApplication rec {
>  
>    checkInputs = with python3Packages; [ pytestCheckHook ];
>  
> +  preBuild = ''
> +    export SETUPTOOLS_SCM_PRETEND_VERSION="${version}"
> +  '';

looks a little cleaner, IMO
```suggestion
    SETUPTOOLS_SCM_PRETEND_VERSION= version;
```
