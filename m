From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.perfplot: 0.5.0 -> 0.8.4, fix build by packaging new dependencies
Date: Sun, 11 Oct 2020 02:08:47 +0000
Message-ID: <100168.rc502854555@nixpkgs.nixlore.dev>
In-Reply-To: <100168.patch.b5b8839e0a4a@nixpkgs.nixlore.dev>
References: <100168@nixpkgs.nixlore.dev> <100168.patch.b5b8839e0a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100168#discussion_r502854555
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dufte/default.nix b/pkgs/development/python-modules/dufte/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +  format = "pyproject";
> +
> +  propagatedBuildInputs = [
> +    importlib-metadata
> +    matplotlib
> +    numpy
> +  ];

https://github.com/nschloe/dufte/blob/b08815ea12c6dbff419ff65aa36860f2af54afaf/setup.cfg#L30
```suggestion
  propagatedBuildInputs = [
    matplotlib
    numpy
  ] ++ lib.optionals (pythonOlder "3.8") [
    importlib-metadata
  ];
```
