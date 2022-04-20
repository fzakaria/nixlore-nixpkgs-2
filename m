From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncdu_2: CPU features impurity
Date: Wed, 20 Apr 2022 17:35:07 +0000
Message-ID: <169461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169461
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The output will include recent vector instructions if and only if the builder supports them. This break reproducibility.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get on an Intel Sandy Bridge machine
2. Run a derivation from a substituter. This results in a `SIGILL` due to a `vmovups xmm0 xmmword ptr` instruction
3. Build locally and run. No `SIGILL`

### Expected behavior
Both derivations should be identical.

### Screenshots
This is the segfault inside an assembly debugger
![image](https://user-images.githubusercontent.com/15657735/164289727-187650bb-3a8f-4755-8d65-5141bb62bd20.png)
### Additional context
This might affect `zig` projects in general. @andrewrk @AndersonTorres

This is both an impurity and a usability problem because I cannot use certain derivations on some of my older computers.

### Notify maintainers
@pSub @SuperSandro2000 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05.20220417.1ffba9f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/etc/nix/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169461
