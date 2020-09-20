From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.yq: update, repackage as library, fix tests
Date: Sun, 20 Sep 2020 22:41:18 +0000
Message-ID: <98282.rc491743294@nixpkgs.nixlore.dev>
In-Reply-To: <98282.patch.40a58cc65bec@nixpkgs.nixlore.dev>
References: <98282@nixpkgs.nixlore.dev> <98282.patch.40a58cc65bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98282#discussion_r491743294
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
> @@ -14,27 +15,31 @@
> [...]
>     coverage
>     flake8
> -   jq
> +   pkgs.jq
>     toml
>    ];
>  
>    checkPhase = "pytest ./test/test.py";

```suggestion
  checkPhase = "pytest ./test/test.py";
  
  pythonImportsCheck =  [ "yq" ];
```

this will probably work with either Package or Application, but can't hurt
