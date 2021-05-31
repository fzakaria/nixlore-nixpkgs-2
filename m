From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimbo: add shell completions
Date: Mon, 31 May 2021 09:57:44 +0000
Message-ID: <123165.rc642370259@nixpkgs.nixlore.dev>
In-Reply-To: <123165.patch.6e588e5b0eb1@nixpkgs.nixlore.dev>
References: <123165@nixpkgs.nixlore.dev> <123165.patch.6e588e5b0eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123165#discussion_r642370259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nimbo/default.nix b/pkgs/applications/misc/nimbo/default.nix
> @@ -12,13 +13,20 @@ buildPythonApplication rec {
>      rev = "v${version}";
>      sha256 = "1fs28s9ynfxrb4rzba6cmik0kl0q0vkpb4zdappsq62jqf960k24";
>    };
> -
> -  propagatedBuildInputs = [ setuptools boto3 awscli requests click pyyaml pydantic ];
> +  nativeBuildInputs = [ installShellFiles ];
> +  propagatedBuildInputs =
> +    [ setuptools boto3 awscli requests click pyyaml pydantic ];

```suggestion
  propagatedBuildInputs = [ setuptools boto3 awscli requests click pyyaml pydantic ];
```

also makes the diff more readable.
