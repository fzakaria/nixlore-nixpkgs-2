From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sun, 02 May 2021 08:13:12 +0000
Message-ID: <121425.rc624652871@nixpkgs.nixlore.dev>
In-Reply-To: <121425.rc624554335@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev> <121425.rc624554335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#discussion_r624652871
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +        outputHashMode = "recursive";
> +        outputHashAlgo = "sha256";
> +        inherit outputHash;
> +
> +        nativeBuildInputs = with python3.pkgs; [ pythonWithMitmproxy pythonPip curl cacert ];
> +
> +        phases = [ "buildPhase" ];

fixed in 147d9a50ffe51e7fa1b853001c17d23079926ad1
