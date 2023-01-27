From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.asyncssh: add optional-dependencies
Date: Fri, 27 Jan 2023 01:16:18 +0000
Message-ID: <212411.rc1088495423@nixpkgs.nixlore.dev>
In-Reply-To: <212411.patch.d433beb6c44d@nixpkgs.nixlore.dev>
References: <212411@nixpkgs.nixlore.dev> <212411.patch.d433beb6c44d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212411#discussion_r1088495423
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
> @@ -31,23 +31,43 @@ buildPythonPackage rec {
> [...]
>      pytestCheckHook
> -  ];
> +  ] ++ passthru.optional-dependencies.bcrypt
> +  ++ passthru.optional-dependencies.fido2
> +  ++ passthru.optional-dependencies.gssapi
> +  ++ passthru.optional-dependencies.libnacl
> +  ++ passthru.optional-dependencies.pkcs11
> +  ++ passthru.optional-dependencies.pyOpenSSL;

```suggestion
  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
```
