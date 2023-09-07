From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Thu, 07 Sep 2023 02:49:32 +0000
Message-ID: <253711.rc1318026797@nixpkgs.nixlore.dev>
In-Reply-To: <253711.r1614497474@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.r1614497474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1318026797
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indexed_zstd/default.nix b/pkgs/development/python-modules/indexed_zstd/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "89c09eaebbfa8a10634934b816cc3baa1a00e616bcc9e81f31546220e853bef6";
> +  };
> +
> +  nativeBuildInputs = [ cython zstd ];
> +
> +  buildInputs = [ zstd ];

This runs and builds for me
```suggestion
  buildInputs = [ zstd pkgs.zstd.dev ];
```

```shell
$ /home/dylan/src/nixpkgs/result/bin/ratarmount --version
ratarmount 0.14.0
ratarmountcore 0.6.0

System Software:

Python 3.10.12
FUSE 2.9.9
libsqlite3 3.42.0

Compression Backends:

indexed_bzip2 1.4.1
rapidgzip 0.10.1
indexed_gzip 1.8.5
xz 0.4.0
lzmaffi 0.3.0
indexed_zstd 1.1.3
rarfile 4.0
```
