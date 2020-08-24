From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Mon, 24 Aug 2020 11:56:57 +0000
Message-ID: <95863.rc475546752@nixpkgs.nixlore.dev>
In-Reply-To: <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r475546752
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/pylode/default.nix b/pkgs/misc/pylode/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pytest
> +    falcon
> +    isodate
> +    six
> +  ];
> +
> +  # Import errors in pylode tests
> +  doCheck = false;

Try like this (replacing ``pytest`` in arguments with ``pytestCheckHook``:
```suggestion
  checkInputs = [ pytestCheckHook ];
```
My guess is that you're getting version conflicts between the installed version of ``pyLODE`` in $out and the tests in the source directory. See https://github.com/NixOS/nixpkgs/pull/95689#issuecomment-675220146 (esp. ``5.``) for a possible solution.

Tests are generally preferred if they exist. If this was a python package vs application, I'd recommend doing ``pythonImportsCheck = [ "name_of_python_package_here" ];``
