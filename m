From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310Packages.pygls: 0.13.0 -> 1.0.0, python310Packges.cmake-language-server: 0.1.6 -> unstable-2023-01-08
Date: Tue, 24 Jan 2023 13:15:11 +0000
Message-ID: <211901.rc1085303492@nixpkgs.nixlore.dev>
In-Reply-To: <211901.patch.8220ac3380bb@nixpkgs.nixlore.dev>
References: <211901@nixpkgs.nixlore.dev> <211901.patch.8220ac3380bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211901#discussion_r1085303492
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lsprotocol/default.nix b/pkgs/development/python-modules/lsprotocol/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    cattrs
> +  ];
> +
> +  checkInputs = [
> +    jsonschema
> +    pyhamcrest
> +    pytest
> +  ];

The `lsprotocol` build is failing with `nox > Program pytest not found.` when running `nixpkgs-review`.

This seems to happen because of  #206742. It has to use `nativeCheckInputs` for `pytest` now. 

```suggestion
  nativeCheckInputs = [
    pytest
  ];

  checkInputs = [
    jsonschema
    pyhamcrest
  ];
```
