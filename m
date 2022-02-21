From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.aesara: init at 2.4.0
Date: Mon, 21 Feb 2022 22:38:06 +0000
Message-ID: <160155.rc811461698@nixpkgs.nixlore.dev>
In-Reply-To: <160155.rc810286578@nixpkgs.nixlore.dev>
References: <160155@nixpkgs.nixlore.dev> <160155.rc810286578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160155#discussion_r811461698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aesara/default.nix b/pkgs/development/python-modules/aesara/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    numba
> +    numba-scipy
> +    libgpuarray
> +    sympy
> +    cython
> +  ];
> +
> +  # Test failing with: `collect2: error: ld returned 1 exit status`

I think the problem is related to this line: ```/homeless-shelter/.aesara/compiledir_Linux-5.4--generic-x86_64-with-glibc2.33--3.9.10-64/tmpl3kgilx3/mfd7e6d3547b91eb16dd42369ba7533d8a8769a2ee66a413b9ed97a60305d8231.so' used in link```

That file shouldn't exist because ``/homeless-shelter`` does not exist. I think you want to set ``$HOME`` to a temporary directory before the build step.

```nix
preBuild = ''
  export HOME=$(mktemp -d)
'';
```
