From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: split outputs
Date: Sat, 22 Apr 2023 21:51:46 +0000
Message-ID: <224533.c1518832018@nixpkgs.nixlore.dev>
In-Reply-To: <224533@nixpkgs.nixlore.dev>
References: <224533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224533#issuecomment-1518832018
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently our `build-cuda-redist-package.nix` puts static archives, executables, and headers with shared libraries into the same output. This means we cannot meaningfully separate `buildInputs` from `nativeBuildInputs`, and that CUDAToolkit's static archives end up in runtime closures for packages like jax and pytorch.

`buildInputs` are used for dependencies needed at runtime, while `nativeBuildInputs` are used for dependencies needed only during the build process. This means there is no distinction between the dependencies required for building the package and the dependencies required for running the package.

> Splitting the outputs should be trivial: add an output in build-cuda-redist-package.nix, move `.a` files to the new output.

I find this [writing a split derivation](https://nixos.org/manual/nixpkgs/stable/#sec-multiple-outputs-). We add the `outputs` attributes list. `out` is the default output directory, and `static` is the new output to store the static libraries. Then in `installPhase` this refers to the `$static` variable and the `$static/lib` path that will store the static libraries.
```nix
outputs = [ "out" "static" ];

  nativeBuildInputs = [
    autoPatchelfHook
    # This hook will make sure libcuda can be found
    # in typically /lib/opengl-driver by adding that
    # directory to the rpath of all ELF binaries.
    # Check e.g. with `patchelf --print-rpath path/to/my/binary
    autoAddOpenGLRunpathHook
  ];

  dontBuild = true;

  # TODO: choose whether to install static/dynamic libs
  installPhase = ''
    runHook preInstall
    rm LICENSE
    mkdir -p $out $static/lib
    mv * $out
    runHook postInstall
  '';
```
What about other libraries, headers and so on that are not needed in the runtime closure? Should we separate those as well? For example: `$out/include` for header files that are not needed in the runtime closure? I see now that those files are much smaller in size so we will only move `.a` files.

Now how do we actually move those static libraries in the `installPhase`?

* `mkdir -p $out $static/lib` creates the output directories for the default output and the static output.
* `mv * $out` moves all the libraries into the default output directory.
* next line should move the `.a` static libraries from the `$out` into the static directory `$static/lib`

I see for example at [Issue #164141](https://github.com/NixOS/nixpkgs/issues/164141) that these static libraries are a general problem, and not so trivial it seems. I am looking for the possible ways to move those static libraries into the static directory.

I *find* that using `find` with `-exec` is a common way to do this. So the `installPhase` will then be defined like:
```nix
# TODO: choose whether to install static/dynamic libs
  installPhase = ''
    runHook preInstall
    rm LICENSE
    mkdir -p $out $static/lib
    mv * $out
    find $out -name "*.a" -exec mv {} $static/lib/ \;
    runHook postInstall
  '';
```
Now when I try to save the file I do not have permissions to do so:
```nix
Failed to save 'build-cuda-redist-package.nix': Unable to write file '/nix/store/26d6xg6m11gp22al1gxr1h8zdfmf9j94-source/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix' (Unknown (FileSystemError): Error: EROFS: read-only file system, open '/nix/store/26d6xg6m11gp22al1gxr1h8zdfmf9j94-source/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix')
```
I'm doing something dumb with the environment. I haven't understood the way one enters the nix shell or if this is needed here as well. First I did `git checkout -b fix-cuda-static-libs` and then the `nix edit nixpkgs#cudaPackages.cuda_cudart` but I think this isn't correct to simply update the file. Also if I simply run
```nix
nix eval --impure --expr "<nixpkgs>"
/nix/store/26d6xg6m11gp22al1gxr1h8zdfmf9j94-source
```
I have to investigate more. Reading the nixpkgs manual and watching [Nixpkgs - Adding a package to unstable/master branch](https://youtu.be/fvj8H5yUKu8) by Jon Ringer
