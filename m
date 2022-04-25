From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init/nutils
Date: Mon, 25 Apr 2022 13:28:33 +0000
Message-ID: <169716.rc857626646@nixpkgs.nixlore.dev>
In-Reply-To: <169716.patch.fae5f5aa902f@nixpkgs.nixlore.dev>
References: <169716@nixpkgs.nixlore.dev> <169716.patch.fae5f5aa902f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169716#discussion_r857626646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nutils/default.nix b/pkgs/development/python-modules/nutils/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  pythonImportChecks = [ "nutils" ];
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    treelog
> +    stringly
> +  ];

```suggestion
  propagatedBuildInputs = [
    numpy
    treelog
    stringly
  ];
  
  checkPhase = ''
    ${python.interpreter} -m unittest discover -b -t . -s tests
  '';

  pythonImportChecks = [ "nutils" ];
```
