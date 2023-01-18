From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Wed, 18 Jan 2023 13:46:02 +0000
Message-ID: <211117.c1387099451@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1387099451
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also ran into this problem, as well as several others. It seems that mathematica-cuda does not work on `13.2` due to missing libraries, while working on `13.0` or so at the same time. Also bunch of older mathematica versions do not start due to annoying `qt platform plugin` error, that was supposed to be fixed, but randomly returns.
I believe that it's caused by some dependency conflicts, probably autopatchelf patches way too many things, didn't dig deeper into that though.

Instead I decided to use FHS hack, it provides some benefits:
1) Update of dependencies does not trigger long reinstallation process, also it's easier to debug stuff. My list of dependencies turned out to be significantly smaller than in generic.nix.
2) Cuda works, no qt platform plugin errors (at least on `13.2`)

[Here is file](https://gist.github.com/jys1670/23d901f53daff842eb2fd984686d2361), with example usage as follows:
```nix
mathematica-fhs = pkgs.callPackage ./mathematica-fhs.nix {
      nvidia_x11 = config.boot.kernelPackages.nvidia_x11;
      cudaPackages = cudaPackages_11_6;
}
```
