From: "Alexis211" <Alexis211@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrtlsdr: 0.2.7 -> 0.2.93
Date: Mon, 05 Jun 2023 09:04:59 +0000
Message-ID: <235721.rc1217762722@nixpkgs.nixlore.dev>
In-Reply-To: <235721.rc1216531855@nixpkgs.nixlore.dev>
References: <235721@nixpkgs.nixlore.dev> <235721.rc1216531855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235721#discussion_r1217762722
X-GitHub-Login: Alexis211
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrtlsdr/default.nix b/pkgs/development/python-modules/pyrtlsdr/default.nix
> @@ -3,32 +3,19 @@
> [...]
> -    (fetchpatch {
> -      url = "${meta.homepage}/commit/97dc3d0.patch";
> -      sha256 = "1v1j0n91jwpsiam2j34yj71z4h39cvk4gi4565zgjrzsq6xr93i0";
> -    })
> -  ];
> -
> -  nativeBuildInputs = [ m2r ];
> +  propagatedBuildInputs = [ setuptools ];

I don't really understand how this works but `setuptools` seems to be required at runtime. If I put it in `nativeBuildInputs` instead, I get this error when trying to use the library:
```
$ python myscript.py
Traceback (most recent call last):
  File "/path/to/myscript.py", line 6, in <module>
    from rtlsdr import RtlSdr
  File "/nix/store/snmxzglk7whjmlnzqw7j67s3hhy07ry7-python3-3.10.11-env/lib/python3.10/site-packages/rtlsdr/__init__.py", line 19, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
