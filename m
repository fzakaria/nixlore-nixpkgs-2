From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Sun, 24 Apr 2022 18:36:04 +0000
Message-ID: <170113.rc857163525@nixpkgs.nixlore.dev>
In-Reply-To: <170113.rc857156062@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.rc857156062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r857163525
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "sha256-L3u5BHS5tARS2aIiQbumADkuzw1Aw4Yuav8H8tRNYNg=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ninja python ];
> +  buildInputs = [ scikit-build ];
> +
> +  doCheck = true;
> +  checkInputs = [ pytest numpy ];

It throws
```
============================= test session starts ==============================
platform linux -- Python 3.9.12, pytest-7.1.1, pluggy-1.0.0
rootdir: /build/source/build
collected 0 items                                                              

============================ no tests ran in 0.05s =============================
error: builder for '/nix/store/a06jfbkfqahb677n4kqwsra0dnfpm0j1-segyio-1.9.9.drv' failed with exit code 5;
       last 10 log lines:
       > patching script interpreter paths in /nix/store/ikl65csfck1h4blcvwd3bc9yzpavkfxk-segyio-1.9.9
       > checking for references to /build/ in /nix/store/ikl65csfck1h4blcvwd3bc9yzpavkfxk-segyio-1.9.9...
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.9.12, pytest-7.1.1, pluggy-1.0.0
       > rootdir: /build/source/build
       > collected 0 items                                                              
       >
       > ============================ no tests ran in 0.05s =============================
       For full logs, run 'nix log /nix/store/a06jfbkfqahb677n4kqwsra0dnfpm0j1-segyio-1.9.9.drv'.
 ```
