From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia-bin is broken
Date: Mon, 18 Jul 2022 14:45:08 +0000
Message-ID: <181960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181960
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
after updating to channel 20.05, I cannot use julia-bin with `DocumenterTools.jl` because of some not found c dependencies. I guess the same problem appears at many other places.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install nixos with channel 20.05 and `julia-bin`
2. run julia
3. run within julia `using DocumenterTools; DocumenterTools.genkeys(user="jolin-io", repo="StructEquality.jl")`
4. it will fail

for more details about the error see this issue at DocumenterTools.jl
https://github.com/JuliaDocs/DocumenterTools.jl/issues/62

### Expected behavior
Julia should just work, please.

### Screenshots

### Additional context

### Notify maintainers
@ninjin @raskin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.18.10, NixOS, 22.05 (Quokka), 22.05.1711.c06d5fa9c60`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.8.1`
- channels(root): `"nixos-22.05, nixos-unstable"`
- channels(ssahm): `"nixos-21.05.1226.f77036342e2"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181960
