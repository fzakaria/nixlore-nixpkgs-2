From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Fri, 12 May 2023 15:56:05 +0000
Message-ID: <230370.rc1192545520@nixpkgs.nixlore.dev>
In-Reply-To: <230370.patch.d2d8f408c867@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.patch.d2d8f408c867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1192545520
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/abstract-singleton/default.nix b/pkgs/development/python-modules/abstract-singleton/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-2X0m7Ly3Qi943xsLykigPfW6BM9YhExtoDOnhAvqroI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    hatchling
> +  ];
> +

```suggestion

  pythonImportsCheck = [
  	"abstract_singleton"
  ];

	doCheck = false; # no tests
```

- Disable checks when there are none.
- Provide an imports check when there are no tests
