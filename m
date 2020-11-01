From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor rabbitvcs
Date: Sun, 01 Nov 2020 19:47:43 +0000
Message-ID: <102378.rc515663637@nixpkgs.nixlore.dev>
In-Reply-To: <102378.patch.99c1b97dc899@nixpkgs.nixlore.dev>
References: <102378@nixpkgs.nixlore.dev> <102378.patch.99c1b97dc899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102378#discussion_r515663637
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycxx/default.nix b/pkgs/development/python-modules/pycxx/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "MUMU+/qsm92WENYFxfjQsSuR8/nE/asYG8HgIbaAaz0=";
> +  };
> +
> +  outputs = [ "out" "dev" ];
> +
> +  postInstall = ''
> +    mkdir -p $dev/include
> +    mv $out/include/python3.8/CXX/ $dev/include/CXX/

```suggestion
    mv $out/include/${python.libPrefix}/CXX/ $dev/include/CXX/
```
