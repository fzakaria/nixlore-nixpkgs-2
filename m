From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt-retrieval-plugin: init at unstable-2023-03-28
Date: Thu, 30 Mar 2023 20:33:31 +0000
Message-ID: <223955.rc1153759444@nixpkgs.nixlore.dev>
In-Reply-To: <223955.patch.d01dbc1d6331@nixpkgs.nixlore.dev>
References: <223955@nixpkgs.nixlore.dev> <223955.patch.d01dbc1d6331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223955#discussion_r1153759444
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiktoken/default.nix b/pkgs/development/python-modules/tiktoken/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +let
> +  pname = "tiktoken";
> +  version = "0.2.0";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-30Gj1HhJl1e1sy6uXpdlfPFZ2NnmdkBJ3Xw6u0nhtA8=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "openai";
    repo = pname;
    rev = "refs/tags/${version}";
    hash = "sha256-5YucJjoYAUTRy7oJ3yb2uE1UZDLIPXnV0bJIDgwGOeA=";
  };
```

We could (!) also use fetchFromGitHub - but that would be more of a style choice from me.
