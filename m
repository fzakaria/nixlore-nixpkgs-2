From: "Panadestein" <Panadestein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use globally defined Python environment with Qtile
Date: Tue, 05 Apr 2022 11:11:58 +0000
Message-ID: <167328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167328
X-GitHub-Login: Panadestein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When enabling the Qtile window manager, globally defined Python environments cannot be used.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Declaratively  define a global Python environment in `configuration.nix`:

    ```nix
    environment.systemPackages = with pkgs; [
       (let
          my-python-packages = python-packages: with python-packages; [
            matplotlib
            numpy
            pandas
            scikit-learn
          ];
          python-with-my-packages = python3.withPackages my-python-packages;
        in
          python-with-my-packages)
    ];
    ```
2. Test Python environment:

    ```console
    $ python -c "import numpy"
    $ python -c "import sys; print(sys.prefix)"
    /nix/store/kc9bsiwsbadhs165ryr4b6xbsb0wccmc-python3-3.9.6-env
    ```
3. Enable Qtile:

    ```nix
    services.xserver.windowManager = {
      qtile = {
        enable = true;
      };
    };
    ```
4. Previously defined Python environment is no longer available:

   ```console
   $ python -c "import numpy"
   Traceback (most recent call last):
    File "<string>", line 1, in <module>
   ModuleNotFoundError: No module named 'numpy'
   $ python -c "import sys; print(sys.prefix)"
   /nix/store/z43s37a755b2i8nd6mibjzjjjjdl7f3n-qtile-0.18.1
   ```
### Expected behavior
I expect to be able to use globally defined Python environments regardless of the window manager in use, in this case, Qtile.

### Additional context
This issue has been briefly discussed in NixOS [discourse](https://discourse.nixos.org/t/using-qtile-changes-python-environment/18472).

### Notify maintainers
@kamilchm @jonringer

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(loren): `"nixos-21.11-21.11.335481.604c44137d9"`
 - channels(root): `"nixos-21.11.336820.af0a9bc0e53, nixos-unstable-22.05pre365028.710fed5a248"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167328
