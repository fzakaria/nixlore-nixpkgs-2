From: "dnadlinger" <dnadlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3: Enabling optimisations as documented leads to duplicated packages when pulling in aiohttp or filelock
Date: Fri, 11 Mar 2022 01:55:13 +0000
Message-ID: <163639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163639
X-GitHub-Login: dnadlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to the [Nix Python docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#optimizations-optimizations), it should be possible to enable optimisations using `python3.override`. However, this doesn't actually appear to work if some packages are required, among them aiohttp and filelock. 

### Steps To Reproduce
Try to build the following flake:
```nix
{
# Using current master (github:NixOS/nixpkgs/3e644bd62489b516292c816f70bf0052c693b3c7), but
#  inputs.nixpkgs.url = github:NixOS/nixpkgs/nixos-21.11;
# also shows the issue.
  outputs = { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      python = pkgs.python3.override {
          enableOptimizations = true;
          reproducibleBuild = false;
          self = python;
      };
    in {
      defaultPackage.x86_64-linux = python.withPackages (ps: [ps.filelock]);
    };
}
```

```
error: builder for '/nix/store/ykm663rbf1d8lm4583kzlwkffy0ifgp1-python3.9-filelock-3.4.2.drv' failed with exit code 1;
       last 10 log lines:
       >   packaging 21.3 (/nix/store/k97wcaz4zyh18dvxcis1xk6ymfsmykqh-python3.9-packaging-21.3/lib/python3.9/site-packages)
       >   packaging 21.3 (/nix/store/4j80m3dgxhdncx5g89gl1h8yia4kf00p-python3.9-packaging-21.3/lib/python3.9/site-packages)
       > Found duplicated packages in closure for dependency 'pyparsing':
       >   pyparsing 3.0.6 (/nix/store/xqbab5gbf3ad8qrg34m88w43y3y6wn43-python3.9-pyparsing-3.0.6/lib/python3.9/site-packages)
       >   pyparsing 3.0.6 (/nix/store/3yyiz59na88bi04h7n36dfqavsg3cs93-python3.9-pyparsing-3.0.6/lib/python3.9/site-packages)
       > Found duplicated packages in closure for dependency 'six':
       >   six 1.16.0 (/nix/store/h4a60ziqsm9n9glv114m3zwhkq5lfi6k-python3.9-six-1.16.0/lib/python3.9/site-packages)
       >   six 1.16.0 (/nix/store/qd8x2fppvsd9fyk06l359fgi8y4wl0hg-python3.9-six-1.16.0/lib/python3.9/site-packages)
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/ykm663rbf1d8lm4583kzlwkffy0ifgp1-python3.9-filelock-3.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/0lm4xz48a9zn0jmbpjizldi3bc4x3ga5-python3.9-pytest-xdist-2.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0b0jpw2snha5x7yliq5rca67wg38f895-python3.9-hypothesis-6.35.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vgbf89iinaciyyjixwc9250h2jgw2di5-python3.9-cryptography-36.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rasqxpj48ahhxfmbypidnp6bjrzqv302-python3.9-pytest-asyncio-0.17.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vqzfgxgy3ddcs7759qs9gfpbd7zl3knc-python3.9-pytest-mock-3.6.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z16vcxi1n9y7h4iy9rr86gag958cim7f-python3.9-aiohttp-3.8.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rhdln8jaz5zymbw2ss47aixsng4g6qsj-python3-3.9.10-env.drv' failed to build
```

### Expected behavior
This should build successfully.

### Additional context

The `nix-store -q --tree` output is 2245 lines long, but the two different instances of the libraries are clearly visible: [filelock-deps.txt](https://github.com/NixOS/nixpkgs/files/8228363/filelock-deps.txt)

Not sure I understand what is going on here, but does this potentially involve some cyclic dependencies between Python packages?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-169-generic, Ubuntu, 18.04.5 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(ion): `"nixpkgs-21.05"`
 - nixpkgs: `/home/ion/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163639
