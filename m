From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timeline: init at 2.4.0
Date: Fri, 23 Apr 2021 22:39:06 +0000
Message-ID: <120453.rc619528199@nixpkgs.nixlore.dev>
In-Reply-To: <120453.patch.5b8248891fa8@nixpkgs.nixlore.dev>
References: <120453@nixpkgs.nixlore.dev> <120453.patch.5b8248891fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120453#discussion_r619528199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humblewx/default.nix b/pkgs/development/python-modules/humblewx/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    for i in examples/*; do
> +      ${python.interpreter} $i
> +    done
> +    runHook postCheck
> +  '';
> +
> +  # Unable to access the X Display, is $DISPLAY set properly?
> +  doCheck = false;

```suggestion
  doCheck = false;
  
  pythonImportsCheck = [ "humblewx" ];
```
