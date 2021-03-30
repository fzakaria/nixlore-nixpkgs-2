From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Tue, 30 Mar 2021 07:23:21 +0000
Message-ID: <118018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

The `docker load` command supports loading tarballs that contain
multiple docker images with their respective image names and tags. This
enables distributing these images as a single file which simplifies the
release of software when an application requires multiple services to
run.

However, pkgs.dockerTools only create tarballs with a single docker
image and there exists is no mechanism in nixpkgs to combine the created
tarballs. This commit implements merging of tarballs in a way that is
compatible with `docker load`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Example
```console
$ nix repl .
Loading '.'...
Added 13742 variables.

nix-repl> bashImage = dockerTools.buildImage { name = "bash"; tag = "latest"; contents = [bashInteractive];}

nix-repl> redisImage = dockerTools.buildImage {name = "redis"; tag = "latest"; contents = [redis];}

nix-repl> :b dockerTools.mergeImages bashImage redisImage

this derivation produced the following outputs:
  out -> /nix/store/k92yyrcsq01q03849gzg4ppd5jsqj312-merge-docker-images
$ docker load < /nix/store/k92yyrcsq01q03849gzg4ppd5jsqj312-merge-docker-images
Loaded image: bash:latest
dcaeb884ff62: Loading layer  159.4MB/159.4MB
Loaded image: redis:latest
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118018
base-commit: d1183f3dc44b9ee5134fcbcd45555c48aa678e93
