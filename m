From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdtoolkit: init at 3.2.8
Date: Wed, 11 Aug 2021 23:44:10 +0000
Message-ID: <132174.rc687266328@nixpkgs.nixlore.dev>
In-Reply-To: <132174.patch.d9aff0adcd00@nixpkgs.nixlore.dev>
References: <132174@nixpkgs.nixlore.dev> <132174.patch.d9aff0adcd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132174#discussion_r687266328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gdtoolkit/default.nix b/pkgs/development/tools/gdtoolkit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  buildInputs = [ lark-parser docopt pyyaml setuptools ];
> +  propagatedBuildInputs = [ lark-parser docopt pyyaml setuptools ];
> +
> +  preConfigure = ''
> +    sed -i 's/lark-parser==0.8.0/lark-parser>=0.8.0/' setup.py
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace setup.py \
      --replace "lark-parser==0.8.0" "lark-parser>=0.8.0"
  '';
```
