From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.sphinxcontrib-confluencebuilder: init at 1.8.0
Date: Sat, 30 Jul 2022 04:03:35 +0000
Message-ID: <182857.rc933727202@nixpkgs.nixlore.dev>
In-Reply-To: <182857.patch.e989d0cdd143@nixpkgs.nixlore.dev>
References: <182857@nixpkgs.nixlore.dev> <182857.patch.e989d0cdd143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182857#discussion_r933727202
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-confluencebuilder/default.nix b/pkgs/development/python-modules/sphinxcontrib-confluencebuilder/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  propagatedBuildInputs = [
> +    docutils
> +    sphinx
> +    requests
> +    jinja2
> +  ];
> +
> +  # Something about the way the unit tests are structured in this project is causing them to fail

I got tests running, but they have a circular dependency on Sphinx, which seems... messy. Per [this package](https://github.com/NixOS/nixpkgs/blob/180147d3dc9df04abc958e15417451096d95a414/pkgs/development/python-modules/sphinxcontrib-serializinghtml/default.nix#L17), we should do the same here.

```suggestion
  # Tests are disabled due to a circular dependency on Sphinx
```
