From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hs-dbus-signature: init at 0.7
Date: Fri, 05 Aug 2022 21:57:33 +0000
Message-ID: <184593.rc939315566@nixpkgs.nixlore.dev>
In-Reply-To: <184593.patch.4e10fadfee24@nixpkgs.nixlore.dev>
References: <184593@nixpkgs.nixlore.dev> <184593.patch.4e10fadfee24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184593#discussion_r939315566
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hs-dbus-signature/default.nix b/pkgs/development/python-modules/hs-dbus-signature/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "0.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-NNnTcSX+K8zU+sj1QBd13h7aEXN9VqltJMNWCuhgZ6I=";
> +  };
> +
> +  checkInputs = [ hypothesis ];

```suggestion
  checkInputs = [ hypothesis ];
 
  checkPhase = ''
    runHook preCheck
    
    ${python.interpreter} -m unittest discover
    
    runHook postCheck
  '';
```

Let's make the check phase explicit. Relying on `python setup.py test` is deprecated.

Also please add a `pythonImportsCheck`  for `hs_dbus_signature`
