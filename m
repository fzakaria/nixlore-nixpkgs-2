From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium in container `Fontconfig error: Cannot load default config file: No such file: (null)`
Date: Fri, 03 Jun 2022 09:23:36 +0000
Message-ID: <176081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176081
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems to be a resurrection of https://github.com/NixOS/nixpkgs/issues/101211, or at least I found proper STR.

When Chromium is executed inside a container, it cannot find fontconfig and it fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add this `flake.nix`:
    ```nix
    {
      inputs.nixpkgs.url = "nixpkgs/f1c9c23aad972787f00f175651e4cb0d7c7fd5ea";
      outputs = {
        self,
        nixpkgs,
      }: let
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
      in {
        packages.x86_64-linux.default = pkgs.dockerTools.streamLayeredImage {
          name = "chromium";
          tag = "latest";
          config = {
            Cmd = [
              "${pkgs.chromium}/bin/chromium"
              "--headless"
              "--no-default-browser-check"
              "--no-first-run"
              "--disable-extensions"
              "--disable-background-networking"
              "--disable-background-timer-throttling"
              "--disable-backgrounding-occluded-windows"
              "--disable-renderer-backgrounding"
              "--disable-breakpad"
              "--disable-client-side-phishing-detection"
              "--disable-crash-reporter"
              "--disable-default-apps"
              "--disable-dev-shm-usage"
              "--disable-device-discovery-notifications"
              "--disable-namespace-sandbox"
              "--user-data-dir=/tmp/chrome-data-dir"
              "--disable-translate"
              "--autoplay-policy=no-user-gesture-required"
              "--window-size=1366x768"
              "--remote-debugging-address=127.0.0.1"
              "--remote-debugging-port=0"
              "--no-sandbox"
              "--disable-gpu"
            ];
          };
        };
        devShells.x86_64-linux.default = pkgs.mkShell {
          buildInputs = [pkgs.podman];
        };
      };
    }
    ```
3. Run these commands:
    ```sh
    nix develop # to enter the shell with podman
    nix build
    ./result | podman load
    podman run --rm -it --mount type=tmpfs,tmpfs-size=512M,destination=/tmp localhost/chromium:latest
    ```
### Expected behavior
Chromium shouldn't fail with the fontconfig error.

### Screenshots
N/A

### Additional context
I'm packaging [Odoo](https://www.odoo.com) in a container. It uses Chromium behind the scenes to run unit tests. I included [all the flags it uses](https://github.com/odoo/odoo/blob/5020f6eb91f2c84eaaa4ba65f5a25ae8f04820a0/odoo/tests/common.py#L913-L936) (resolved) to run Chromium in a container-friendly fashion.

Tests fail with `Inspector.targetCrashed` error.

[A similar container-based approach based on debian](https://github.com/Tecnativa/doodba) doesn't crash like this. I inspected the same command in both containers and found that this issue's error is the main difference.

When I run the same command outside the container, Chromium works happily. My guess is that it's getting the font config from my host OS (Fedora Silverblue 36). I'm not using NixOS FWIW.

### Notify maintainers

@primeos @thefloweringash

### Metadata
I gave a nix flake to get it more reproducible, so I guess this is the required metadata:
```console
[user@system:~]$ nix --version
nix (Nix) 2.8.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176081
