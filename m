From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dvc-task: init at 0.1.2
Date: Sat, 06 Aug 2022 03:01:12 +0000
Message-ID: <185317.rc939472253@nixpkgs.nixlore.dev>
In-Reply-To: <185317.patch.1a6018b45aa0@nixpkgs.nixlore.dev>
References: <185317@nixpkgs.nixlore.dev> <185317.patch.1a6018b45aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185317#discussion_r939472253
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dvc-task/default.nix b/pkgs/development/python-modules/dvc-task/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    funcy
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace "kombu>=5.3.0a1" "kombu==5.2.4"
> +    substituteInPlace setup.cfg \
> +      --replace "celery>=5.3.0a1,<6" "celery==5.2.7"

```suggestion
      --replace "celery>=5.3.0a1,<6" "celery~=5.2"
```
