From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init/nutils
Date: Mon, 25 Apr 2022 13:25:34 +0000
Message-ID: <169716.rc857623584@nixpkgs.nixlore.dev>
In-Reply-To: <169716.patch.fae5f5aa902f@nixpkgs.nixlore.dev>
References: <169716@nixpkgs.nixlore.dev> <169716.patch.fae5f5aa902f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169716#discussion_r857623584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stringly/default.nix b/pkgs/development/python-modules/stringly/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "sha256:09fi9dgf27v4qi0mwwms7hpwim9qpyalckd66p7nlmfp6c8bzppq";
> +  };
> +
> +  pythonImportsCheck = [ "stringly" ];
> +
> +  propagatedBuildInputs = [
> +    typing-extensions
> +  ];

```suggestion
  propagatedBuildInputs = [
    typing-extensions
  ];
  
  checkPhase = ''
    ${python.interpreter} -m unittest
  '';
  
  pythonImportsCheck = [ "stringly" ];
```
