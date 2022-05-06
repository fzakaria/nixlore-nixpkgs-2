From: "marcosrdac" <marcosrdac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warp-lang: init at 0.2.0
Date: Fri, 06 May 2022 22:36:34 +0000
Message-ID: <171873.rc867251639@nixpkgs.nixlore.dev>
In-Reply-To: <171873.patch.a3e707f7be61@nixpkgs.nixlore.dev>
References: <171873@nixpkgs.nixlore.dev> <171873.patch.a3e707f7be61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171873#discussion_r867251639
X-GitHub-Login: marcosrdac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-htcUS/qPqL2eyT7c+rnE/SQPR7mAVwf/F2OlDtJVMs8=";
> +  };
> +
> +  propagatedBuildInputs = [ cudatoolkit numpy ];
> +  pythonImportsCheck = [ "warp" ];
> +
> +  # Needs CUDA device at runtime to run the tests
> +  doCheck = false;

I tried to run the tests for warp, but during the nix build it  yields:

```
running build_ext
error: libstdc++.so.6: cannot open shared object file: No such file or directory
/build/warp-lang-0.2.0/warp/types.py:13: UserWarning: The NumPy module was reloaded (imported a second time). This can in some cases result in small but subtle issues and is discouraged.
  import numpy as np
error: builder for '/nix/store/zqqh4vg2x6wfag9ink4vhjhpwzzpxn6w-python3.9-warp-lang-0.2.0.drv' failed with exit code 1
```
