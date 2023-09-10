From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.fvcore: init at 0.1.5
Date: Sun, 10 Sep 2023 23:28:04 +0000
Message-ID: <215116.rc1320885155@nixpkgs.nixlore.dev>
In-Reply-To: <215116.r1618950829@nixpkgs.nixlore.dev>
References: <215116@nixpkgs.nixlore.dev> <215116.r1618950829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215116#discussion_r1320885155
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fvcore/default.nix b/pkgs/development/python-modules/fvcore/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    tabulate
> +    termcolor
> +    tqdm
> +    yacs
> +  ];
> +
> +  propagatedBuildInputs = [
> +    torch

```suggestion
```

[They consider it a "dependency"](https://github.com/facebookresearch/fvcore/blob/0f2b23b6f93e36041d9a74764ee824541cf0a0e5/.circleci/config.yml#L44), but it is only needed [in `fcvore.nn` and in tests](https://github.com/search?q=repo%3Afacebookresearch%2Ffvcore+%2Fimport+torch%2F&type=code). 

Consider adding it as an optional dependency, as with shapely.
