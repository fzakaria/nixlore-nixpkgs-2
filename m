From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor rabbitvcs
Date: Sun, 01 Nov 2020 19:52:24 +0000
Message-ID: <102378.rc515664141@nixpkgs.nixlore.dev>
In-Reply-To: <102378.rc515663637@nixpkgs.nixlore.dev>
References: <102378@nixpkgs.nixlore.dev> <102378.rc515663637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102378#discussion_r515664141
X-GitHub-Login: SuperSandro2000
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

error for Python 3.7 confirms that.

```
installing
Executing pipInstallPhase
/private/tmp/nix-build-python3.7-pycxx-7.1.4.drv-0/pycxx-7.1.4/dist /private/tmp/nix-build-python3.7-pycxx-7.1.4.drv-0/pycxx-7.1.4
Processing ./CXX-7.1.4-py3-none-any.whl
Installing collected packages: CXX
Successfully installed CXX-7.1.4
/private/tmp/nix-build-python3.7-pycxx-7.1.4.drv-0/pycxx-7.1.4
mv: cannot stat '/nix/store/krrqnnrw5zx4s6q1yg1dh0s4s1q8wgnq-python3.7-pycxx-7.1.4/include/python3.8/CXX/': No such file or directory
```
