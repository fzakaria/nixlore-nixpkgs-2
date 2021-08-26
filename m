From: "saidelmark" <saidelmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Minikube zsh completions are broken upstream
Date: Thu, 26 Aug 2021 09:42:55 +0000
Message-ID: <135768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135768
X-GitHub-Login: saidelmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[Minikube](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/applications/networking/cluster/minikube/default.nix) zsh completions are broken. Not sure about bash and fish, not familiar with them enough to properly check.
On an attempt to trigger completion the following is printed:
```console
_minikube_root_command:36: bad math expression: operand expected at `"resume"'
```

This happens in minikube v1.22.0 (and probably v1.21.0)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure zsh completions
2. Install minikube via nix (nixpkgs-unstable channel, other channels seem to have older versions where this might not be a problem)
3. Try triggering completions for minikube from zsh

### Expected behavior
I expect to see shell completions

### Additional context
This is a know problem of minikube in general: https://github.com/kubernetes/minikube/issues/11348 (or [this comment](https://github.com/kubernetes/minikube/issues/11348#issuecomment-864180281) and forward).
The issue both describes the problem and suggests a solution (a simple patch to either `completion.go` before compilation or `_minikube` after generating completions files).

Not sure when this will be addressed upstream, so it would be good to have a patched version in the repositories until it's fixed globally.

### Notify maintainers
@ebzzry @copumpkin @vdemeester @atkinschang @Chili-Man

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60-1-MANJARO, Manjaro Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(mark): `"nixpkgs-21.11pre311289.503209808cd"`
 - nixpkgs: `/home/mark/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
Not sure what to put here and if it's applicable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135768
