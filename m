From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sourceInputCompletionHook: init
Date: Wed, 18 Nov 2020 23:30:38 +0000
Message-ID: <104225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It's been a recurrent theme that there's some pain with `nix-shell` and bringing in some tools, only to have shell completion not work without adding additional code to `shellHook`. This solves that! (at least for bash)

This hasn't been tested with zsh or fish, as running `nix-shell` even with those shells will drop me into a bash shell.

If this does get added, may have it added to `mkShell` by default, as that's likely intended user behavior.

Also, I don't feel strongly about the name, if anyone can come up with a better name, I'll gladly change it.

example scenario:
```
$ kubectl
The program ‘kubectl’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.kubectl
  nix-env -iA nixos.kubernetes
  nix-env -iA nixos.openshift
$ cat shell.nix
with import ./. { };

mkShell rec {
  buildInputs = [
    exa
    kubectl
    hyperfine
    sourceInputCompletionHook
  ];
}

$ nix-shell
Completions added for: kubectl hyperfine exa

[nix-shell:/home/jon/projects/nixpkgs]$ kubectl <tab><tab>
alpha          auth           convert        diff           get            plugin         scale          wait
annotate       autoscale      cordon         drain          kustomize      port-forward   set
api-resources  certificate    cp             edit           label          proxy          taint
api-versions   cluster-info   create         exec           logs           replace        top
apply          completion     delete         explain        options        rollout        uncordon
attach         config         describe       expose         patch          run            version
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104225
base-commit: ecd3ac0fbdb94a4cacf84e9c2ca6f1f8d670cba4
