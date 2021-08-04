From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage on macOS requires NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM
Date: Wed, 04 Aug 2021 04:01:29 +0000
Message-ID: <132616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132616
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Using `dockerTools.buildImage` on macOS requires using `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM`.
### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a new nix file:
    ```nix
    let
        pkgs = import <nixpkgs> { };
        pkgsLinux = import <nixpkgs> { system = "x86_64-linux"; };

    in

    pkgs.dockerTools.buildImage {
    name = "hello-docker";
    config = {
        Cmd = [ "${pkgsLinux.hello}/bin/hello" ];
    };
    }
    ```
2. Build it with `nix-build --show-trace`
3. Get error
    ```
    error: while evaluating the attribute 'handled' at /nix/store/ki037hma7q4dqj73wd8hg27plp45my3r-nixpkgs-21.11pre299952.7918dc5148d/nixpkgs/pkgs/stdenv/generic/check-meta.nix:301:7:
    while evaluating 'handleEvalIssue' at /nix/store/ki037hma7q4dqj73wd8hg27plp45my3r-nixpkgs-21.11pre299952.7918dc5148d/nixpkgs/pkgs/stdenv/generic/check-meta.nix:188:38, called from /nix/store/ki037hma7q4dqj73wd8hg27plp45my3r-nixpkgs-21.11pre299952.7918dc5148d/nixpkgs/pkgs/stdenv/generic/check-meta.nix:302:14:
    Package ‘docker-image-hello-docker.tar.gz’ in /nix/store/ki037hma7q4dqj73wd8hg27plp45my3r-nixpkgs-21.11pre299952.7918dc5148d/nixpkgs/pkgs/build-support/trivial-builders.nix:76 is not supported on ‘x86_64-darwin’, refusing to evaluate.

    a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
    for a single invocation of the nix tools.

        $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

    b) For `nixos-rebuild` you can set
    { nixpkgs.config.allowUnsupportedSystem = true; }
    in configuration.nix to override this.

    c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
    { allowUnsupportedSystem = true; }
    to ~/.config/nixpkgs/config.nix.
    ```
### Expected behavior
The derivation and the built docker image work fine, and should build correctly even without `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM`.

### Additional context
I believe this might be due to https://github.com/NixOS/nixpkgs/blob/b1b78ac65d9d91e3cb39a1996cc585721be1ec78/pkgs/build-support/docker/default.nix#L552-L553, while it's true docker cannot run macOS binaries, nix can be used to build Linux binaries on macOS, either by downloading them from a binary cache or by cross compiling, and those binaries can be put in docker images.

### Notify maintainers

cc @roberth

### Metadata
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixpkgs-21.11pre299952.7918dc5148d"`
 - channels(uri): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132616
