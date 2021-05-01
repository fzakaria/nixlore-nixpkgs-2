From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratarmount: init at 0.7.0
Date: Sat, 01 May 2021 17:35:12 +0000
Message-ID: <121412.rc624540509@nixpkgs.nixlore.dev>
In-Reply-To: <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
References: <121412@nixpkgs.nixlore.dev> <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121412#discussion_r624540509
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indexed_gzip/default.nix b/pkgs/development/python-modules/indexed_gzip/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "08v3j34vii2ad8v2clrw63dxyqxkccfaxfdv5qwbq5bny1dxrc7x";
> +  };
> +
> +  buildInputs = [ cython pkgs.zlib ];
> +
> +  checkInputs = [ cython pytest-runner numpy ];

```suggestion
  nativeBuildInputs = [ cython ];
  
  buildInputs = [ zlib ];

  checkInputs = [ pytest-runner numpy ];
```
