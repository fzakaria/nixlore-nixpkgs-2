From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.wordcloud: 1.6.0 -> 1.8.1
Date: Wed, 30 Dec 2020 04:19:17 +0000
Message-ID: <107906.rc549930355@nixpkgs.nixlore.dev>
In-Reply-To: <107906.patch.5d84589c3d74@nixpkgs.nixlore.dev>
References: <107906@nixpkgs.nixlore.dev> <107906.patch.5d84589c3d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107906#discussion_r549930355
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wordcloud/default.nix b/pkgs/development/python-modules/wordcloud/default.nix
> @@ -3,30 +3,38 @@
> [...]
>    };
>  
> +  nativeBuildInputs = [ cython ];
>    propagatedBuildInputs = [ matplotlib numpy pillow ];
>  
>    # Tests require extra dependencies
> -  checkInputs = [ mock pytest pytestcov ];
> +  installCheckInputs = [ mock pytestCheckHook pytestcov ];

```suggestion
  checkInputs = [ mock pytestCheckHook pytestcov ];
```
