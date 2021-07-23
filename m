From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coqPackages.VST lacks IO theories
Date: Fri, 23 Jul 2021 09:06:54 +0000
Message-ID: <131203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131203
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
VST doesn't seem to compile files like `io_events.v` in the `floyd` folder, so the user cannot use it.

I have a WIP that tries to resolve this with `fetchSubmodules = true;` but it still doesn't seem to help, see https://github.com/siraben/nixpkgs/blob/a888551ff8afd30d3ce5dcc0a753c20910640aee/pkgs/development/coq-modules/VST/default.nix

### Steps To Reproduce
```ShellSession
-bash-4.2$ NIXPKGS_ALLOW_UNFREE=1 nix shell --impure .#coqPackages.VST .#coq
bash-4.2$ coqtop
Welcome to Coq 8.13.2 (January 1980)

Coq < Require Import VST.floyd.io_events.
Toplevel input, characters 15-34:
> Require Import VST.floyd.io_events.
>                ^^^^^^^^^^^^^^^^^^^
Error: Cannot find a physical path bound to logical path matching suffix
VST.floyd.
```
### Expected behavior
The user should be able to import and use `io_events` from VST.

### Notify maintainers
@vbgl @CohenCyril

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131203
