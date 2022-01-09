From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptoolsCheckHook: deprecate
Date: Sun, 09 Jan 2022 08:27:32 +0000
Message-ID: <124002.rc780749668@nixpkgs.nixlore.dev>
In-Reply-To: <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
References: <124002@nixpkgs.nixlore.dev> <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124002#discussion_r780749668
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contextlib2/default.nix b/pkgs/development/python-modules/contextlib2/default.nix
> @@ -15,6 +15,16 @@ buildPythonPackage rec {
> [...]
>    checkInputs = [ unittest2 ];
>  
> +  # pytest based tests fail with:
> +  #   TypeError: 'NoneType' object is not callable
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    python setup.py test

```suggestion
    ${python.interpreter} setup.py test
```
