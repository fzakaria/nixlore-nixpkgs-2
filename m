From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Sun, 10 Jul 2022 18:36:22 +0000
Message-ID: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`documentation.nixos.includeAllModules = true` causes infinite recursion with specific modules. Specifically importing [this module](https://github.com/pinpox/lollypops/blob/706dc38ccf39b7cbff91977034ecbc1035d213d8/module.nix) and setting the above option results in an infinite recursion. The full stack trace is here: https://gist.github.com/pinpox/edb874416067048a044eae1656207cca

With the kind help of @roberth over on matrix we've narrowed it down to a problem of the manual build when using `specialArgs`:

>  the manual build doesn't include the custom specialArgs

I have tried working around it by setting `buildDocsInSandbox = true` in the module (`false` doesn't work either) and by adding a `defaultText` to each option of the module.

Quoting:

> I think this affects any config that imports from a specialArgs module argument
> the problematic specialArgs is here https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/documentation.nix#L44
> we ought to wire that up somehow. Probably best to add specialArgs as _module.specialArgs in the module system

@roberth let me know if I forgot any useful information. Also pinging @pennae as he might be able to help with this.

### Steps To Reproduce
Steps to reproduce the behaviour:
1. set `documentation.nixos.includeAllModules = true`
2. Import lollypops.nixosModules.lollypops as shown [here](https://github.com/pinpox/nixos/blob/go-task/modules/lollypops-common/default.nix#L4)
3. `nixos-rebuild switch`

### Expected behaviour
Documentation is build without errors

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
- https://gist.github.com/pinpox/edb874416067048a044eae1656207cca
- https://github.com/pinpox/nixos/blob/go-task/modules/lollypops-common/default.nix#L4
- https://github.com/pinpox/lollypops/blob/706dc38ccf39b7cbff91977034ecbc1035d213d8/module.nix

### Notify maintainers

@roberth @pennae @alyssais @kraem

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.51, NixOS, 22.11 (Raccoon), 22.11.20220708.b39924f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/02pg1kr963gyk2qs3m9hg1lvfgvvhmjy-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181009
