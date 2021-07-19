From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqtgraph: 0.12.1 -> 0.12.2 and enable tests
Date: Mon, 19 Jul 2021 12:41:23 +0000
Message-ID: <130560.rc672261011@nixpkgs.nixlore.dev>
In-Reply-To: <130560.patch.e6723a40b1de@nixpkgs.nixlore.dev>
References: <130560@nixpkgs.nixlore.dev> <130560.patch.e6723a40b1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130560#discussion_r672261011
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
> @@ -1,26 +1,58 @@
> [...]
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/pyqtgraph/pyqtgraph/commit/2de5cd78da92b48e48255be2f41ae332cf8bb675.patch";
> +      sha256 = "1hy86psqyl6ipvbg23zvackkd6f7ajs6qll0mbs0x2zmrj92hk00";
> +    })
> +  ];
> +
> +  propagatedBuildInputs = [ numpy pyqt5 scipy pyopengl ];

```suggestion
  propagatedBuildInputs = [
    numpy
    pyopengl 
    pyqt5
    scipy
  ];
```

One package per line, simplifies diffs and merges.
