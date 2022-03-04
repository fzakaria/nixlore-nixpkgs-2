From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfstream: init at 6.3.5
Date: Fri, 04 Mar 2022 13:31:20 +0000
Message-ID: <162743.rc819571029@nixpkgs.nixlore.dev>
In-Reply-To: <162743.rc819472834@nixpkgs.nixlore.dev>
References: <162743@nixpkgs.nixlore.dev> <162743.rc819472834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162743#discussion_r819571029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nfstream/default.nix b/pkgs/development/python-modules/nfstream/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    format = "wheel";
> +    sha256 = "1wqcz4vavay56gf8nn55s67wp61rmyw8s1mzki3b3zbbzwl1zbvy";
> +    abi = "cp39";
> +    python = "cp39";
> +    platform = "manylinux1_x86_64";
> +  };
> +
> +  propagatedBuildInputs = [ psutil numpy dpkt cffi pandas ];

You want

```nix
pythonImportsCheck = [ "nfstream" ];
```
and

```nix
checkInputs = [ pytestCheckHook ];
```

and then fix/disable any failures.
