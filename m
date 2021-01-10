From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: minor cleanup of packages maintained by siraben
Date: Sun, 10 Jan 2021 09:59:22 +0000
Message-ID: <108926.rc554542705@nixpkgs.nixlore.dev>
In-Reply-To: <108926@nixpkgs.nixlore.dev>
References: <108926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108926#discussion_r554542705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-frontmatter/default.nix b/pkgs/development/python-modules/python-frontmatter/default.nix
> @@ -11,20 +11,15 @@ python3Packages.buildPythonPackage rec {
> [...]
> -    six
> -  ];
> +  propagatedBuildInputs = [ pyyaml six ];
>  
> -  checkInputs = with python3Packages; [
> -    pytest
> -  ];
> +  checkInputs = [ pytest ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```

Maybe a separate PR.
