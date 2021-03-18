From: "vroad" <vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] dockerTools.streamLayeredImage: add fakeRootCommands option
Date: Thu, 18 Mar 2021 14:26:47 +0000
Message-ID: <116749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116749
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Allow adding files/directories owned by users other than root.
You can now optionally specify owner of files by running chown, For example:
```nix
let
  sources = import ./nix/sources.nix;
  overlay = _: pkgs: {
    dockerTools = (import sources.nixpkgs-vroad {}).dockerTools;
  };
  pkgs = import sources.nixpkgs {
    overlays = [ overlay ];
  };
in
  pkgs.dockerTools.buildLayeredImage {
    name = "my-app";
    contents = with pkgs; [
      busybox
    ];
    fakeRootCommands = ''
      mkdir -p ./home/jenkins
      chown 1000:1000 ./home/jenkins
    '';
  }
```
I removed user name to user id mapping of the archive by adding `--numeric-owner` option to tar command, since it didn't seem to be needed for creating a docker image.

https://github.com/NixOS/nixpkgs/issues/94636 talks about implementing similar fakeRoot feature, though OP was talking about adding the feature to buildImage, not buildLayeredImage or streamLayeredImage.

It's even possible to allow running programs other than fakeRoot (by adding more options to `streamLayeredImage` ), though to minimize the scope of the pull request, I didn't include it in the changes.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions (WSL Ubuntu, nixos/nix container image)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116749
base-commit: c5383d6046432443fb5b9103af7041ef09a55c5b
