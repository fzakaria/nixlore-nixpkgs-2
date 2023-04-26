From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Wed, 26 Apr 2023 23:02:44 +0000
Message-ID: <215001.rc1178475214@nixpkgs.nixlore.dev>
In-Reply-To: <215001.patch.286e27c139ac@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.patch.286e27c139ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1178475214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplesat/default.nix b/pkgs/development/python-modules/simplesat/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "enthought";
> +    repo = "sat-solver";
> +    rev = "v${version}";
> +    hash = "sha256-6BQn1W2JGrMmNqgxi+sXx06XzNMcvwqYGMkpD0SSpT8=";
> +  };
> +
> +  preConfigure = "cp ${versionFile} simplesat/_version.py";
> +  setuptoolsCheckPhase = "true";

```suggestion
  dontUseSetuptoolsCheck = true;
```
why do we set this? Do you want to disable tests? If so, use doCheck.
