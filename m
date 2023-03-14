From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.asyncssh: add optional-dependencies
Date: Tue, 14 Mar 2023 09:28:15 +0000
Message-ID: <212411.rc1135245571@nixpkgs.nixlore.dev>
In-Reply-To: <212411.rc1088495423@nixpkgs.nixlore.dev>
References: <212411@nixpkgs.nixlore.dev> <212411.rc1088495423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212411#discussion_r1135245571
X-GitHub-Login: fabaff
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

Thanks, updated.
