From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sun, 02 May 2021 13:21:04 +0000
Message-ID: <121425.rc624694148@nixpkgs.nixlore.dev>
In-Reply-To: <121425.patch.52985b94e112@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev> <121425.patch.52985b94e112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#discussion_r624694148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
> @@ -0,0 +1,181 @@
> [...]
> +
> +        name = "python-sources-${targetSystem}";
> +
> +        outputHashMode = "recursive";
> +        outputHashAlgo = "sha256";
> +        inherit outputHash;
> +
> +        nativeBuildInputs = with python3.pkgs; [ pythonWithMitmproxy pythonPip curl cacert ];

```suggestion
        nativeBuildInputs = with python3.pkgs; [ pythonWithMitmproxy pythonPip ] ++ [ curl cacert ];
```
