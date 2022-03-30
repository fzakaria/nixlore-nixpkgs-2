From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opensubdiv: cmake configure fails with cuda11
Date: Wed, 30 Mar 2022 11:09:42 +0000
Message-ID: <166405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166405
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The opensubdiv fails to configure when calling with `cudatoolkit_11`
The package is required for building blender with cuda support.
This issue probably supersedes https://github.com/NixOS/nixpkgs/issues/31426 where opensubdiv seems to have reached the build phase. 
Build log: [/nix/store/73615l3kilb23l2497qj8lgsjffbgdwn-opensubdiv-3.4.4.drv](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2F73615l3kilb23l2497qj8lgsjffbgdwn-opensubdiv-3.4.4.drv/log?via-job=f5fc6166-1af1-4d2f-ae08-ad09efb62b6b)
The overlay: https://github.com/SomeoneSerge/nixpkgs-unfree/blob/2a18afff5689f8df6c481da95484e93dea70f491/configs.nix#L16

### Steps to reproduce

```nix
with (import ./. {
  config.allowUnfree = true;
  config.cudaSupport = true;
  overlays = [(final: prev: {
    cudatoolkit = final.cudatoolkit_11; # cf. https://github.com/SomeoneSerge/nixpkgs-unfree/blob/2a18afff5689f8df6c481da95484e93dea70f491/configs.nix#L16
  })];
});

mkShell {
  buildInputs = [
    blender
  ];
}
```

## Notify maintainers

- [cuda-maintainers](https://github.com/orgs/NixOS/teams/cuda-maintainers)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166405
