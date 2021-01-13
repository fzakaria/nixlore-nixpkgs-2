From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use conditionals for all architecture dependent initrd modules
Date: Wed, 13 Jan 2021 13:57:14 +0000
Message-ID: <109280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109280
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a meta issue to track the changes that are required since we've merged #78430 (resulted in some channel blockers: #109252).

This is important for everything that is part of `modulesClosure` (`allowMissing` is now `false`):
```nix
  # Determine the set of modules that we need to mount the root FS.
  modulesClosure = pkgs.makeModulesClosure {
    rootModules = config.boot.initrd.availableKernelModules ++ config.boot.initrd.kernelModules;
    kernel = modulesTree;
    firmware = firmware;
    allowMissing = false;
  };
```

But for missing firmware we only print a warning: 49130f93b73e61a9e3dff31c3c13c5a9096fa969

Relevant commits:
- fdf32154fc90698ef72ffa96ef39d920e1b9c951
- 49130f93b73e61a9e3dff31c3c13c5a9096fa969
- 8ca33835bae0e9158f0a686dbeb139d979943064 (1a16428c172abc6f61ead6133dd639d10d720905, 9e2880e5fa0cda607ad670cde12dc93735d2f97a)

Open/unresolved issues to consider:
- This breaking change can be problematic for users
  - E.g. https://github.com/NixOS/nixpkgs/pull/78430#issuecomment-759158396: "This makes it really annoying to use NixOS with a custom built kernel. There is a whole bunch of modules that get added to the initrd "by default" in nixos/modules/system/boot/kernel.nix and can't easily be removed:"
  - Can break on uncommon architectures (AFAIK we only test AMD64 and AArch64 on Hydra)
  - Can break with a custom kernel configuration
  - Can break with existing configs (that include typos or modules that aren't available on $arch)

Potential improvements:
- Should we add a NixOS option for `allowMissing` that defaults to `false`?
  -  Reasoning for this idea: We can fix regressions on Hydra and users could contribute fixes for other architectures but we cannot consider all custom kernel configurations (and minimal kernel configs will miss a lot of modules!)
- The error message is not great
  - Why does it suddenly fail and not before -> maybe we could/should add an explanation and instructions (or link to this issue)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109280
