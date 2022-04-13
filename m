From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Wed, 13 Apr 2022 10:15:44 +0000
Message-ID: <165484.rc849319023@nixpkgs.nixlore.dev>
In-Reply-To: <165484.patch.8fe808d10a12@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.patch.8fe808d10a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r849319023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  };
> +
> +  patches = [ ./clear-deps.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace devito/arch/compiler.py --replace \
> +    "obj = super().__new__(cls, *args, **kwargs)" \
> +    "obj = super().__new__(cls)"

```suggestion
    substituteInPlace devito/arch/compiler.py \
      --replace "obj = super().__new__(cls, *args, **kwargs)" "obj = super().__new__(cls)"
```
Please add a short comment why we need this.
