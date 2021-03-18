From: "W1M0R" <W1M0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage layers are 2x too big
Date: Thu, 18 Mar 2021 13:45:03 +0000
Message-ID: <94636.c801941339@nixpkgs.nixlore.dev>
In-Reply-To: <94636@nixpkgs.nixlore.dev>
References: <94636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94636#issuecomment-801941339
X-GitHub-Login: W1M0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like build dependencies are included in the resulting image, increasing the size by at least 30MB.

```nix
pkgs.dockerTools.buildLayeredImage {
  name = "hello-test";
  tag = "latest";
  contents = [ pkgs.hello ]; # pkgs.hello includes: libunistring, libidn2, glibc.
}
```

Most of the images that I am trying to build include the following transitive build dependencies: 
1. libunistring 
2. libidn2 
3. glibc (30MB)
4. bash 
5. gcc

This means that it seems currently impossible to build Docker images that are smaller than 30MB using nix.

I believe the build dependencies are included, because if I set `contents = [ pkgs.p7zip ]` and I use `/nix/store/*glibc/bin/ldd` to inspect the dependencies of `7z`, `7za` and `7zr`, they have no dependencies. So it looks like they are statically built and don't need dependencies 1-5 to run.

Here are the layers according to `dive`:

![buildImage](https://user-images.githubusercontent.com/618853/111635448-26f68600-8800-11eb-8b4b-805903637437.png)

Does anyone know how to take an existing derivation, e.g. p7zip, and remove dependencies 1 - 5 from its runtime dependencies, so that buildImage/buildLayeredImage will not include those layers?
