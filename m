From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlc: init at 1.11
Date: Wed, 19 May 2021 21:30:19 +0000
Message-ID: <123613.rc635597690@nixpkgs.nixlore.dev>
In-Reply-To: <123613.patch.9bc16d2c92c8@nixpkgs.nixlore.dev>
References: <123613@nixpkgs.nixlore.dev> <123613.patch.9bc16d2c92c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123613#discussion_r635597690
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wlc/default.nix b/pkgs/tools/misc/wlc/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "1.11";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256:0ysx250v2qycy1m3jj0wxmyf2f5n8fxf6br69vcbyq2cnqw609nx";
> +  };
> +
> +  propagatedBuildInputs = [ argcomplete python-dateutil requests pyxdg pre-commit pytest pytest-cov responses twine ];

really long, testing inputs should go in checkInputs
```suggestion
  propagatedBuildInputs = [
    argcomplete
    python-dateutil
    requests
    pyxdg
    pre-commit
    responses
    twine
  ];
    
    checkInputs = [
      pytestCheckHook
      pytest-cov
   ]
```
