From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-09-15 (python3: 3.10 -> 3.11)
Date: Thu, 21 Sep 2023 11:39:05 +0000
Message-ID: <251878.rc1332918240@nixpkgs.nixlore.dev>
In-Reply-To: <251878@nixpkgs.nixlore.dev>
References: <251878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251878#discussion_r1332918240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netutils/default.nix b/pkgs/development/python-modules/netutils/default.nix
> @@ -30,6 +31,12 @@ buildPythonPackage rec {
> [...]
> +    jsonschema
> +    napalm
> +  ];
> +
> +  passthru.optional-dependencies.optionals = [
> +    jsonschema
>      napalm
>    ];

```suggestion
  propagatedBuildInputs = passthru.optional-dependencies.optionals;

  passthru.optional-dependencies.optionals = [
    jsonschema
    napalm
  ];
```
