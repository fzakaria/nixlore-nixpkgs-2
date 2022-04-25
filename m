From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.flask-testing: disable failing tests
Date: Mon, 25 Apr 2022 22:37:20 +0000
Message-ID: <170243.rc858078792@nixpkgs.nixlore.dev>
In-Reply-To: <170243.patch.fa0d07bd15d9@nixpkgs.nixlore.dev>
References: <170243@nixpkgs.nixlore.dev> <170243.patch.fa0d07bd15d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170243#discussion_r858078792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/swaglyrics/default.nix b/pkgs/tools/misc/swaglyrics/default.nix
> @@ -22,20 +42,22 @@ python3.pkgs.buildPythonApplication rec {
>        --replace 'flask==2.0.1' 'flask>=2.0.1'
>    '';
>  
> -  preBuild = "export HOME=$NIX_BUILD_TOP";
> +  preBuild = ''
> +    export HOME=$NIX_BUILD_TOP

```suggestion
    export HOME=$(mktemp -d)
```
