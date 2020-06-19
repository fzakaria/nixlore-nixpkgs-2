From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Fri, 19 Jun 2020 07:45:41 +0000
Message-ID: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In the context of client work, we (@utdemir and myself) have been producing large (multi-GB) docker images with Nix. These images work nicely once produced, with the obvious limitations of unwieldy images, but the machinery for producing them via Nix is costly in a couple of senses:

1. A great deal of IO is performed in the course of building images, since intermediate tar files are created for each layer, then a final tar created for the full image.
2. Docker images are often immediately loaded into a docker daemon or copied around with tools like `skopeo`, but `dockerTools` always realises them into the Nix store, where they will be included in binary caches and generally take up lots of disk space, particularly in a CI environment.

We set about addressing both of these costs, by using the following scheme:

* Firstly, we rewrite the Nix + bash code for producing a docker image tarball as a Python program which avoids creating intermediate files.
* Next, we provide a `streamLayeredImage` function, analogous to `buildLayeredImage`, but which produce as their outputs scripts which - when run - write the corresponding docker image to `stdout`, streaming directly from the underlying layer content store paths. For many users, this will be all they need.
* `buildLayeredImage` uses the new `streamLayeredImage` machinery to realise the image tarballs into the Nix store as before, for those users who still want this functionality.

Our results have been encouraging locally. Given the following example large image definition:
```nix
{nixpkgs}:
let
  pkgs = import nixpkgs { };
in
pkgs.dockerTools.buildLayeredImage {
  name = "test";
  maxLayers = 4;
  tag = "latest";
  contents = [
    (pkgs.writeScriptBin "test" "echo 1212")
    pkgs.ghc
    pkgs.qt4
    pkgs.qemu
    pkgs.clang
  ];
  config = {
    Cmd = "ghci";
  };
}
```
building after these changes takes 1m33s vs 5m58s with the previous code. Additionally, with the `streamLayeredImage` function, the same image can be piped to `docker load` in 2 minutes 30 seconds.

We're presenting these changes for feedback on API and approach. Some further notes:

- These changes pass the existing nixos tests.
- Other offline testing in our local project environment has taken place.
- We target a newer Docker image standard ([1.2](https://github.com/moby/moby/blob/master/image/spec/v1.2.md)) than the previous code, and therefore do not need to use `tarsum`. We believe that the newer standard - which has been supported since Docker 1.12 - should be fine for all reasonable real-world uses.
- There was previously the ability to override ownership of files in images to a non-root user, but this does not seem necessary or desirable, and we have not provided that option.
- If additional documentation is needed as part of this, we'd be happy to provide it if directed.
- We have yet to add some separate tests for the streaming API: the code is covered by existing tests, but specific test cases may be helpful to prevent regressions later.
- `buildImage` does not use `buildLayeredImage` to build a one-layered image, since previously those two functions had parallel implementations. We have not changed this, but there is an opportunity to do so.

Thanks!

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91084
base-commit: 60f0e62b3c397ea34413f78b2a4cb4c7fe60dfd7
