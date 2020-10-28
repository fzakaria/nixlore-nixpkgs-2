From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hass nabucasa.0.37.1
Date: Wed, 28 Oct 2020 18:04:57 +0000
Message-ID: <101958.rc513656912@nixpkgs.nixlore.dev>
In-Reply-To: <101958.patch.da519e3a2b74@nixpkgs.nixlore.dev>
References: <101958@nixpkgs.nixlore.dev> <101958.patch.da519e3a2b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101958#discussion_r513656912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jose/default.nix b/pkgs/development/python-modules/python-jose/default.nix
> @@ -23,6 +23,11 @@ buildPythonPackage rec {
>      cryptography # optional dependency, but needed in tests
>    ];
>  
> +  patches = [
> +    # relax ecdsa deps
> +    ./ecdsa.patch
> +  ];

```suggestion
  patchPhase = ''
    substituteInPlace requirements.txt \
      --replace 'ecdsa<0.15' 'ecdsa' \
      --replace 'ecdsa <0.15' 'ecdsa'
  '';
```
and the patch can be removed. This breaks less often and is better for simple changes like this.
