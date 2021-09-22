From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.maxcube-api: init at 0.4.3
Date: Wed, 22 Sep 2021 13:37:45 +0000
Message-ID: <138833.rc713951483@nixpkgs.nixlore.dev>
In-Reply-To: <138833.patch.bc68bde97401@nixpkgs.nixlore.dev>
References: <138833@nixpkgs.nixlore.dev> <138833.patch.bc68bde97401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138833#discussion_r713951483
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maxcube-api/default.nix b/pkgs/development/python-modules/maxcube-api/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    substituteInPlace setup.py --replace "license=license" "license='MIT'"
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ${python.interpreter} -m unittest discover
> +    runHook postCheck
> +  '';

```suggestion
  '';

  pythonImportsCheck = [ "maxcube" ];
```
