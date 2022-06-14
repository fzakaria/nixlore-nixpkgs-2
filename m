From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages: fix some cross compilation
Date: Tue, 14 Jun 2022 06:11:10 +0000
Message-ID: <177591.rc896410466@nixpkgs.nixlore.dev>
In-Reply-To: <177591.patch.54cefcabb4de@nixpkgs.nixlore.dev>
References: <177591@nixpkgs.nixlore.dev> <177591.patch.54cefcabb4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177591#discussion_r896410466
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libversion/default.nix b/pkgs/development/python-modules/libversion/default.nix
> @@ -28,6 +34,15 @@ buildPythonPackage rec {
>      libversion
>    ];
>  
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  preCheck = ''

```suggestion
  postBuild = ''
```

Maybe that's more logical? Or does it first need to be installed etc?
