From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lispPackages: Just use CL_SOURCE_REGISTRY, not both CL_SOURCE_REGISTRY and asdf:initialize-source-registry
Date: Thu, 13 Jan 2022 21:46:57 +0000
Message-ID: <154939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154939
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In a typical package, `CL_SOURCE_REGISTRY` is initialized via `cl-wrapper-script`'s setup hook, while `NIX_LISP_ASDF_PATHS` gets set by `buildLispPackage` (`define-package.nix`), and picked up by `cl-wrapper.sh`, which uses it to construct a chunk of *code that gets evaled*, which ends up calling `(asdf:initialize-source-registry)`.

This results in systems whose build scripts call `asdf:initialize-source-registry` themselves losing all the ASDF paths!

### Steps To Reproduce

`example.lisp`
```
(asdf:initialize-source-registry
  '(:source-registry
     :inherit-configuration))
(asdf:load-system "iterate")
```

in a shell with `cl-wrapper.sh` and `lispPackages.iterate`
```
$ cl-wrapper.sh sbcl --load example.lisp
```

### Expected behavior

`iterate` should be loaded

### Additional context

ASDF's behavior may be changed to make `(asdf:initialize-source-registry '(:source-registry :inherit-configuration))` a no-op in the future (changing the semantics of `:inherit-configuration`), but this bug exists for the current nixpkgs version, and the patch to make it a no-op has not been written.

### Notify maintainers

@7c6f434c 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.52, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/nix/store/31jbhzh2pj5zsr5ip983qbknv23kf7d4-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154939
