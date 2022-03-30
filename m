From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Wed, 30 Mar 2022 21:23:55 +0000
Message-ID: <165871.rc838976403@nixpkgs.nixlore.dev>
In-Reply-To: <165871.rc838686109@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.rc838686109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r838976403
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ionhash/default.nix b/pkgs/development/python-modules/ionhash/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "'pytest-runner'," ""
> +  '';
> +
> +  propagatedBuildInputs = [ amazon-ion six ];
> +
> +  checkInputs = [ pytestCheckHook ];

Okay, I can reproduce this, this is an error related to changes in Python 3.10. I was building with the default Python 3 (3.9) and then it was working, e.g.

```
nix build .#python3Packages.ionhash
```

I will look into if I can fix this error to work with Python 3.10 as well.

Seems importing those should be from `collections.abc` instead of `collections`:
https://stackoverflow.com/questions/70013988/importerror-cannot-import-name-mutablemapping-from-collections-usr-local
