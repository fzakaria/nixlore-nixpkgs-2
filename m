From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptoolsCheckHook: deprecate
Date: Sun, 09 Jan 2022 08:30:22 +0000
Message-ID: <124002.rc780749948@nixpkgs.nixlore.dev>
In-Reply-To: <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
References: <124002@nixpkgs.nixlore.dev> <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124002#discussion_r780749948
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-mock/default.nix b/pkgs/development/python-modules/requests-mock/default.nix
> @@ -25,6 +25,16 @@ buildPythonPackage rec {
> [...]
>    checkInputs = [ mock purl testrepository testtools pytest ];
>  
> +  # pytest based tests raise:
> +  #   AttributeError: 'FixtureRequest' object has no attribute 'url'
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    python setup.py test

```suggestion
    ${python.interpreter} setup.py test
```
