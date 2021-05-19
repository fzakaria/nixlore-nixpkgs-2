From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-bin_2: 2.2.0 -> 2.4.0
Date: Wed, 19 May 2021 19:20:45 +0000
Message-ID: <121998.rc635521202@nixpkgs.nixlore.dev>
In-Reply-To: <121998.patch.0ed9c1d975e3@nixpkgs.nixlore.dev>
References: <121998@nixpkgs.nixlore.dev> <121998.patch.0ed9c1d975e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121998#discussion_r635521202
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/binary-hashes.nix b/pkgs/development/python-modules/tensorflow/binary-hashes.nix
> @@ -1,51 +1,39 @@
> [...]
> +  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.4.0-cp37-cp37m-macosx_10_14_x86_64.whl";
> +  sha256 = "1mgfyjgcwvx5jzawrpfnbch5sqw7kpnzp35rfxj22kwdsl28r47r";
> +};
> +mac_py_38_cpu = {
> +  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.4.0-cp38-cp38-macosx_10_14_x86_64.whl";
> +  sha256 = "034qh0nk786wxzma58179g086x479c3pd9vi8v8p26grs6f2fm0p";
>  };
>  }

needs another:
```
attribute 'mac_py_39_cpu' missing, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-7/pkgs/development/python-modules/tensorflow/bin.nix:67:15
```

or disable for python >= 3.9 
```
disabled = pythonAtLeast "3.9";
```
