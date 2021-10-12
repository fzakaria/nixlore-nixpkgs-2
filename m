From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.slugid: init 2.0.0
Date: Tue, 12 Oct 2021 23:27:02 +0000
Message-ID: <141409.rc727580637@nixpkgs.nixlore.dev>
In-Reply-To: <141409.patch.4a8cc41e28b7@nixpkgs.nixlore.dev>
References: <141409@nixpkgs.nixlore.dev> <141409.patch.4a8cc41e28b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141409#discussion_r727580637
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slugid/default.nix b/pkgs/development/python-modules/slugid/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "taskcluster";
> +    repo = "slugid.py";
> +    rev = "v${version}";
> +    sha256 = "McBxGRi8KqVhe2Xez5k4G67R5wBCCoh41dRsTKW4xMA=";
> +  };
> +
> +  propagatedBuildInputs = [ tox twine ];
> +

Try to import the package after it has been built and disable tests, because they don't exist.

```suggestion
  pythonImportsCheck = [
    "slugid"
  ];
  
  doCheck = false; # has no tests
```
