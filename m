From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rfcat: init at 1.9.5
Date: Wed, 03 Mar 2021 13:15:28 +0000
Message-ID: <114914.rc586406454@nixpkgs.nixlore.dev>
In-Reply-To: <114914.patch.a35841420fe2@nixpkgs.nixlore.dev>
References: <114914@nixpkgs.nixlore.dev> <114914.patch.a35841420fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114914#discussion_r586406454
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfcat/default.nix b/pkgs/development/python-modules/rfcat/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    numpy
> +    pyserial
> +    pyusb
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} tests/*.py
> +  '';

I think that we could work with the `pytestCheckHook` here. `pythonImportsCheck` is an additional safeguard.

```suggestion
  checkInputs = [
    pytestCheckHook
  ];

  pythonImportsCheck = [ "rflib" ];
```
