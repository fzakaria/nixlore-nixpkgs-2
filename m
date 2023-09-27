From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simplemma: init at 0.9.1
Date: Wed, 27 Sep 2023 22:47:00 +0000
Message-ID: <257436.rc1339303504@nixpkgs.nixlore.dev>
In-Reply-To: <257436.patch.516fac849d3d@nixpkgs.nixlore.dev>
References: <257436@nixpkgs.nixlore.dev> <257436.patch.516fac849d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257436#discussion_r1339303504
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplemma/default.nix b/pkgs/development/python-modules/simplemma/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "adbar";
> +    repo = "simplemma";
> +    rev = "v${version}";
> +    hash = "sha256-2IvAJ+tRnlYISymYXznCGAoUTKkM/PoYwpZpuMSXRYQ=";
> +  };
> +
> +  doCheck = false;

The package seems to have pytest tests. Perhaps you have to delete `.coveragerc`

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
