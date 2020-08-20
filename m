From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Thu, 20 Aug 2020 03:25:16 +0000
Message-ID: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Documented in more detail at https://discourse.nixos.org/t/adding-rstudio-server-r/8644/4, but in short, I wanted to be able to run rstudio-server inside a nix-shell so that I could get plots faster than using X-forwarding.

###### Things done

Modified the rstudio build code to build the server version, with some more tweaks. 

Coarse diff between rstudio  and rstudio-server:
1. Nix file is under the same directory as rstudio. Called server.nix
1. Added to top-level as `rstudio-server`
1. Calls wrap program on each binary
1. Adds `readline6` and `pam` dependencies for building
1. Removes reference to icons (build failed if left in)

Coarse diff between rstudioWrapper and rstudioServerWrapper
1. Uses the same `libPath` wrapping on the `rsession` binary
1. Also adds a `fontconfig` dependency and wrapping to fix the plot fonts issue noted [here](https://stackoverflow.com/questions/62031847/ggplot-axes-are-garbled-look-like-unicode-boxes/63294150#63294150)
2. Wraps `rserver` to point to the wrapped `rsession`

Potential To-Do's
- I think the `rstudio-server` build could be refactored into the same nix file as the `rstudio` build, adding an argument to toggle between the two. 
- I think this could be converted into a NixOS module and made to work with pam. For now it's simple enough to write a a small script to simple authentication (this can be passed to `rserver` as the `--auth-pam-helper` argument if memory serves.)
- I think that `rstudioWrapper` and `rWrapper` should be given the same `fontconfig` fix as `rstudioServerWrapper` but perhaps that's best for another PR.

CC @ehmry @changlinli @ciil 

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ x ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ x ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ x ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95831
base-commit: d18d62d487a523376369559fa7425f67c958da8b
